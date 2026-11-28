# Autodesk Vault Integration Workflow

There are two ways to publish checked-in Inventor models and drawings from Vault to MatStream:

- **Manually:** select files in Vault Client and choose **MatStream → Publish (job processor)**.
- **Automatically on a lifecycle change:** configure a Vault lifecycle transition to queue publishing, for example when a model or drawing becomes Released.

You can use either route or both. This workflow covers **Vault Client setup, file check-in and publishing job submission**. Both routes use Job Processor. Complete the [Autodesk Job Server Integration Workflow](../autodesk-job-server-integration/index.md) first to install the worker, copy the iLogic rules and connect MatStream Connect using the workspace API key.

This workflow assumes you have already installed and configured a working **Vault Professional** environment: working folders, Inventor Vault projects, users, categories, category-assignment rules, revision schemes and lifecycles. The integration uses your existing category names and approval process. **For Vault Basic, use the [Autodesk Inventor Integration Workflow](../inventor-integration/index.md). Vault Basic does not include Job Processor and does not support Vault Client extensions.**

## Before you start

Complete the [shared MatStream setup](../inventor-vault-integration/index.md) first. It covers the workspace wizard, downloads, Connect installation and shared iLogic files.

The [Job Server integration](../autodesk-job-server-integration/index.md) must be configured before publishing. The steps below configure the submitting/releasing computer; its **User login** connection is separate from the **Worker API key connection** on the processing computer.

To explore publishing directly from Inventor, see the [Autodesk Inventor Integration Workflow](../inventor-integration/index.md). It uses the same iLogic rules to publish model information, drawing PDFs and parts-list BOMs. Direct publishing from Inventor is optional. The steps below configure publishing from Vault.

Use the MatStream client extension matching your Vault Client version. The [Vault downloads section](../../integrations/inventor-downloads.md#vault-extension-and-worker-packages) lists the version-specific packages, included source files and verification status for Vault 2025, 2026 and 2027. The screenshots use Vault Professional 2027; see the [version compatibility notes](../../integrations/inventor/vault-publishing.md).

<span id="4-install-matstream-connect-and-the-vault-client-extension"></span>
<span id="3-install-matstream-connect-and-the-vault-client-extension"></span>

<span id="3-install-the-vault-client-extension"></span>

## 1. Install the Vault Client extension

MatStream Connect is installed in the [shared setup](../inventor-vault-integration/index.md#3-install-connect-and-copy-the-rules). This step installs the matching **MatStream Vault Client extension** on each submitting/releasing computer.

[Download the matching Vault package](../../integrations/inventor-downloads.md#vault-extension-and-worker-packages), extract it and follow the client-installation instructions in its README. Close Vault Client before copying its extension files.

Copy client extensions to `C:\ProgramData\Autodesk\Vault <Version>\Extensions`, replacing `<Version>` with **2025**, **2026** or **2027** to match the installed Vault Client. Keep each extension in its own subfolder. For the MatStream client extension, copy the contents of the package's **Client** folder into:

```text
C:\ProgramData\Autodesk\Vault <Version>\Extensions\MatStream.Vault.ReleaseCapture
```

The DLL includes the Vault Client year, for example **MatStream.Vault.ReleaseCapture.2027.dll**. Copy the complete Client folder contents, including the matching registration file; do not rename the DLL yourself. The Custom Job Type names do not include a year.

The supplied installation script creates this folder and copies the files automatically when you run `./Install.ps1 -Component Client`. Restart Vault Client after installation and check that **Tools → MatStream** contains **Publish (job processor)**.

<span id="1-copy-the-sample-into-the-vault-working-folder"></span>

## 2. Copy the sample into the Vault working folder

1. [Download and extract the complete Lube Oil System sample](../../integrations/lube-oil-system-sample.md).
2. In your Vault working folder, copy the extracted **Designs / MatStream Sample** folder into the corresponding **Designs** location. Preserve its subfolders.
3. In Inventor, close other documents and activate your normal **Vault project (.ipj)**. Its workspace and library mappings must resolve the copied files. Use the standalone sample project only for the separate Inventor-only test.
4. Sign into Vault from Inventor. Open **ITM-00001.iam**, **ITM-00001.idw** and **ITM-00006.idw**. The **ITM-00006.iam** subassembly loads with **ITM-00001.iam**.
5. Save the files, then use Inventor's **Vault → Check In**. Include the assemblies, referenced parts and drawings. Inspect the check-in list so no required dependency is left outside Vault.
6. In Vault Client, confirm the files, references, categories, lifecycles and revisions. Manual publishing is available for checked-in files, including files still in Work in Progress.

For the sample layout, the local and Vault folders correspond like this:

| Local working folder | Vault folder |
|---|---|
| `<working folder>\Designs\MatStream Sample` | `$/Designs/MatStream Sample` |
| `...\Standards\Lube Oil\ITM-00001.iam` and `.idw` | Main system model and drawing |
| `...\Standards\Lube Oil\Lube Oil Header\ITM-00006.iam` and `.idw` | Header model and drawing |

[![The complete sample assembly opened in Inventor](../../images/inventor-integration/03-open-lube-oil-system.png)](../../images/inventor-integration/03-open-lube-oil-system.png)

Use an empty sample destination when trying this for the first time. If these filenames already exist in your Vault or working folder, decide whether to reuse that data or choose another test location before copying files over it. Copying files in Windows alone does not check them into Vault.

<span id="2-check-the-vault-prerequisites"></span>

## 3. Check the Vault prerequisites

Use your existing categories and rules. In our sample, **PM Models**, **PM Purchase Parts** and **PM Standard Models** use **Simple Release Process**, while **PM Drawings** uses **Flexible Release Process**. These are examples, not required MatStream category names.

The sample Vault also has the following configuration:

| Area | Configuration |
|---|---|
| Release-account capture | A role named **MatStream Release Capture** grants **Object Get Attributes** and **Object Set Attributes**. Assign it to publishing/releasing users alongside their normal file and lifecycle roles. Users sign out and back in after a role change. They do not need to become Administrators just for capture. |
| Revision mapping | Vault **Revision → Inventor Rev Number**, in the Vault-to-file direction, when the revision must appear in the file or drawing. |
| Status mapping | Vault **State (Historical) → Inventor User Status**, in the Vault-to-file direction, when the Vault state must appear in iProperties or drawing text. This mapping is optional for MatStream publishing. |
| Approval route | Limit who can take each transition. If a drawing must go through review, prevent ordinary users from bypassing **For Review** with a direct Work in Progress → Released transition. Use the approval route your organization requires. |

<span id="5-sign-into-matstream-connect"></span>

## 4. Sign into MatStream Connect

Sign into your **MatStream workspace** in MatStream Connect using **User login**. Keep it running in the system tray under the same Windows user as Vault Client.

The default location of **MatStreamConnect.exe** is:

```text
%LOCALAPPDATA%\Programs\MatStream Connect\MatStreamConnect.exe
```

<img src="../../images/inventor-integration/06-connect-user-login.png" alt="MatStream Connect Login with the User login tab selected; email hidden" width="376">

### Which account publishes?

Vault captures the **MatStream user signed into Connect** when you submit or release files. Publishing uses that user's permissions in the destination workspace. Your Autodesk account email does not need to match your MatStream account.

<span id="6-publish-manually"></span>

## 5. Publish manually

1. Select a checked-in model, for example **ITM-00006.iam**, in Vault Client.
2. **Right-click the selected file** to open its menu. Move the pointer over **MatStream**, then click **Publish (job processor)** in the submenu.
3. Open **Tools → Job Queue…** and note the submitted job.
4. Once processing is complete, open the published model in MatStream Library to view its properties and previews.
5. Repeat with **ITM-00006.idw**, then the main system model and **ITM-00001.idw**.

[![Right-click a file in Vault Client, move over MatStream and click Publish (job processor)](../../images/vault-integration/08-right-click-publish.png)](../../images/vault-integration/08-right-click-publish.png)

The picture shows the pump assembly selected. Use the same right-click command for your selected part, assembly or drawing.

The context menu supports multiple selected parts, assemblies or drawings. Checked-in Work in Progress files can be published manually; their Vault state stays unchanged. Parts with both Part Number and Stock Number empty complete as **Skipped** without creating Library items.

Publishing produces the following results:

| Publication | Result in MatStream |
|---|---|
| IPT / IAM | The Import Profile matches the model to a Library item and applies its configured property mappings and category automations. Enabled thumbnails and 3D previews are published with the item. |
| IDW | Separate drawing PDF linked to its referenced model item; drawing parts list imported as that assembly's BOM. |
| Header BOM | Five rows, POS **1–5**, including **496 mm** of pipe. |
| System BOM | Seventeen rows, POS **1–15, 50, 51**, including **1135 mm** of hose and **1672 mm** of tubing. |

[![Published header BOM with its imported position numbers](../../images/inventor-integration/10-header-bom-full.png)](../../images/inventor-integration/10-header-bom-full.png)

!!! info "Why use the drawing's parts list for the BOM?"
    The model rule does not extract the assembly BOM. During our testing, retrieving the BOM directly from an assembly through Job Processor frequently caused **E_FAIL** errors, particularly with **instance properties**, **virtual items** and **complex BOM structures**. The drawing rule therefore reads the **drawing's parts list** to publish the BOM to MatStream.

On each publication, MatStream applies the Import Profile's lookup rules to find existing items. Matching items are reused, retaining their MatStream item numbers.

<span id="7-add-the-standard-lifecycle-custom-job-types"></span>
<span id="6-add-the-standard-lifecycle-custom-job-types"></span>

## 6. Automatically publish on Release

Vault can queue publishing automatically when a model or drawing moves to **Released**. Configure the model and drawing lifecycles separately: they publish different information using the same Job Processor and MatStream Connect Worker connection.

### Publish a model on Release

For **parts (.ipt) and assemblies (.iam)**, use **MatStream.PublishReleasedModel**. The job runs the model iLogic rule to publish model properties and enabled thumbnail/3D previews. It does not extract an assembly BOM.

1. Open **Tools → Administration → Vault Settings → Behaviors → Lifecycles**.
2. Edit the lifecycle assigned to your models. In this example, it is **Simple Release Process**.
3. Select the **Work in Progress → Released** transition and open it for editing.
4. On **Custom Job Types**, click **Add…** and enter `MatStream.PublishReleasedModel`.
5. Save the transition, lifecycle and Vault Settings dialogs.

[![Configure MatStream.PublishReleasedModel on the Simple Release Process transition from Work in Progress to Released](../../images/vault-integration/09-model-release-transition.png)](../../images/vault-integration/09-model-release-transition.png)

The picture shows the model release example. The lifecycle names and approval route can differ in your Vault.

### Publish a drawing on Release

For **drawings (.idw)**, use **MatStream.PublishReleasedDrawing**. The job runs the drawing iLogic rule to publish the PDF and import the drawing's parts list as the referenced model item's BOM, including positions, quantities and units.

1. In the same **Lifecycles** settings, edit the lifecycle assigned to your drawings. In this example, it is **Flexible Release Process**.
2. Edit the **For Review → Released** transition.
3. On **Custom Job Types**, click **Add…** and enter `MatStream.PublishReleasedDrawing`.
4. Save the transition, lifecycle and Vault Settings dialogs.

[![Configure MatStream.PublishReleasedDrawing on the Flexible Release Process transition from For Review to Released](../../images/vault-integration/10-drawing-release-transition.png)](../../images/vault-integration/10-drawing-release-transition.png)

Add each job to the transitions you use for publishing. Keep your existing approval permissions and Vault property mappings. The Custom Job Type names are the same for all supported Vault years.

Vault creates the normal lifecycle job. The client extension records the initiating MatStream Connect user ID and email in Vault entity attributes for that job. Do not add a second client-side publishing route for the same transition.

<span id="8-release-one-model-and-one-drawing"></span>

<span id="7-release-one-model-and-one-drawing"></span>

## 7. Release a model and a drawing

1. Check in the final changes and resolve any property-compliance errors.
2. Release a model through its configured transition. Vault queues the model publishing job; the completed job publishes its metadata and enabled previews to MatStream.
3. Release its drawing through the drawing approval route. Vault queues the drawing publishing job; the completed job publishes the PDF and parts-list BOM, including position numbers, using the captured MatStream user's permissions.
4. Open the published items in the destination MatStream workspace to view their properties, drawing PDFs and BOMs.

Importing a Released Vault file does not by itself approve the MatStream project for procurement. Configure that behavior explicitly through MatStream's Import Profile automations and project lifecycles. Continue with the [Engineering Project Workflow](../engineering-project/index.md) when the engineering import is correct.

## If a job does not finish

| What you see | Check first |
|---|---|
| No lifecycle job | Check the file lifecycle, transition and saved Custom Job Type. |
| Missing captured user | Check Connect User login, Release account status, the client extension and Object Get/Set Attributes role. A job without captured attribution cannot publish; after signing in, submit a fresh manual publication. |
| Publishing denied | The captured MatStream user must have access to the destination workspace and the required create/update/file permissions. Publishing uses that user's permissions. |
| Property-compliance error | Check the Vault-to-file mappings and compliance details using your existing Vault configuration. |

Read the job result before retrying. Resolve the reported cause rather than creating another revision just to retry publishing.
