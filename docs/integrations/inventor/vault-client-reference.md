# Vault installation and troubleshooting

Use this reference for manual installation paths, sample-file preparation, Vault permissions and detailed publishing checks. For the main steps, follow [Autodesk Vault](vault-client.md).

## Manual installation and extension filenames

MatStream Connect is installed in the [shared setup](index.md#3-install-connect-and-copy-the-rules). This step installs the matching **MatStream Vault Client extension** on each submitting/releasing computer.

[Download the matching Vault package](../inventor-downloads.md#vault-extension-and-worker-packages), extract it and follow the client-installation instructions in its README. Close Vault Client before copying its extension files.

Copy client extensions to `C:\ProgramData\Autodesk\Vault <Version>\Extensions`, replacing `<Version>` with **2025**, **2026** or **2027** to match the installed Vault Client. Keep each extension in its own subfolder. For the MatStream client extension, copy the contents of the package's **Client** folder into:

```text
C:\ProgramData\Autodesk\Vault <Version>\Extensions\MatStream.Vault.ReleaseCapture
```

This is the extension folder. The DLL inside it includes the Vault Client year:

```text
C:\ProgramData\Autodesk\Vault <Version>\Extensions\MatStream.Vault.ReleaseCapture\MatStream.Vault.ReleaseCapture.<Version>.dll
```

For Vault Client 2027, the DLL is **MatStream.Vault.ReleaseCapture.2027.dll**. Copy the complete Client folder contents, including the matching registration file; do not rename the DLL yourself. The Custom Job Type names do not include a year.

The supplied installation script creates this folder and copies the files automatically when you run `./Install.ps1 -Component Client`. Restart Vault Client after installation and check that **Tools → MatStream** contains **Publish (job processor)**.

<span id="1-copy-the-sample-into-the-vault-working-folder"></span>

## Try the Inventor CAD sample

1. [Download and extract the complete Inventor CAD sample](../lube-oil-system-sample.md).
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

## Vault permissions and property mappings

Use your existing categories and rules. In our sample, **PM Models**, **PM Purchase Parts** and **PM Standard Models** use **Simple Release Process**, while **PM Drawings** uses **Flexible Release Process**. These are examples, not required MatStream category names.

The sample Vault also has the following configuration:

| Area | Configuration |
|---|---|
| Release-account capture | A role named **MatStream Release Capture** grants **Object Get Attributes** and **Object Set Attributes**. Assign it to publishing/releasing users alongside their normal file and lifecycle roles. Users sign out and back in after a role change. They do not need to become Administrators just for capture. |
| Revision mapping | Vault **Revision → Inventor Rev Number**, in the Vault-to-file direction, when the revision must appear in the file or drawing. |
| Status mapping | Vault **State (Historical) → Inventor User Status**, in the Vault-to-file direction, when the Vault state must appear in iProperties or drawing text. This mapping is optional for MatStream publishing. |
| Approval route | Limit who can take each transition. If a drawing must go through review, prevent ordinary users from bypassing **For Review** with a direct Work in Progress → Released transition. Use the approval route your organization requires. |


## Publishing results and sample checks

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


## Captured user and lifecycle jobs

Vault captures the MatStream user signed into Connect when a user submits or releases files. The client extension records that user ID and email in Vault attributes for the job. Publishing applies that user's permissions in the destination workspace. The Autodesk account email does not need to match the MatStream account.

Vault creates the lifecycle publishing job. Do not add a second client-side publishing route for the same transition.

Importing a Released Vault file does not by itself approve a MatStream project for procurement. Configure that behavior through Import Profile automations and project lifecycles.

## If a job does not finish

| What you see | Check first |
|---|---|
| No lifecycle job | Check the file lifecycle, transition and saved Custom Job Type. |
| Missing captured user | Check Connect User login, Release account status, the client extension and Object Get/Set Attributes role. A job without captured attribution cannot publish; after signing in, submit a fresh manual publication. |
| Publishing denied | The captured MatStream user must have access to the destination workspace and the required create/update/file permissions. Publishing uses that user's permissions. |
| Property-compliance error | Check the Vault-to-file mappings and compliance details using your existing Vault configuration. |

Read the job result before retrying. Resolve the reported cause rather than creating another revision just to retry publishing.
