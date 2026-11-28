# Publish through Vault Job Processor

Use this setup for **Vault Workgroup or Vault Professional**. Both use the same workflow: Vault queues a custom job, Job Processor runs the tested iLogic rule with Inventor Server, and Connect sends the result to MatStream.

**Vault Basic does not provide this Job Server route.** Use [publishing from Inventor](desktop-publishing.md) with locally obtained CAD files instead.

## Before you install: check the versions

Confirm the versions of your Vault Server, Vault Clients, Inventor and MatStream extensions with your administrator. MatStream's current tested builds cover **Vault Client 2025/2027 account capture and Job Processor 2027**. The same workflow applies to Workgroup, but it requires an extension built for that older client's API. Do not install a 2025/2027 extension into an older Workgroup client.

Autodesk identifies Workgroup 2023 as its final version. See the [Autodesk Workgroup FAQ](https://damassets.autodesk.net/content/dam/autodesk/www/pdfs/autodesk-vault-workgroup-faq-customer-en.pdf) and [Job Server administration for Workgroup and Professional](https://help.autodesk.com/cloudhelp/2023/ENU/Vault-Admin/files/GUID-41C25A0B-81DC-4E5B-B98B-3EA7B280CD97.htm). Product support for jobs and compatibility of a particular MatStream binary are separate checks.

First complete a successful [desktop model and drawing test](desktop-publishing.md). Use the same tested rule files on the job-processing computer.

## 1. Install the right components on each computer

| Computer | Install or configure |
|---|---|
| **Each user's Inventor workstation** | Inventor, its compatible Vault add-in, and the desktop setup if users also publish directly from Inventor. |
| **Each Vault Client that submits manual publishing jobs or releases files** | The matching MatStream Vault Client extension. Users must be signed into Autodesk in that Vault Client. |
| **Job Processor computer** | A compatible Vault Client with Autodesk Job Processor/Inventor Server, the matching MatStream publishing worker and its settings tool, MatStream Connect, and the tested drawing/model iLogic rules. |
| **Vault Server** | Enable the Job Server and configure lifecycle Custom Job Types through normal Vault administration. Connect and iLogic do not need to run on the server unless it is also the chosen Job Processor computer. |
| **MatStream workspace** | Run Inventor integration setup, review the Import Profiles, create a workspace API key and give the executing users their normal publishing permissions. |

A workstation can have more than one role. Job Server is the queue; **Job Processor is the separate application that performs the work**, often on a dedicated computer. See [Autodesk Job Processor overview](https://help.autodesk.com/cloudhelp/2026/ENU/Vault-Admin/files/GUID-DAE28A42-45C3-4501-9BF2-78EE2F42808D.htm).

Obtain the version-matched MatStream Vault extension/worker package from your administrator. The [public CAD sample and iLogic downloads](../inventor-downloads.md) are not a Vault extension installer. Close Vault Client and Job Processor while installing their extensions.

## 2. Connect the Job Processor computer to MatStream

Under the Windows account that will run Job Processor:

1. [Install and start Connect](../matstream-connect.md#installation). Use its stable installation folder, such as `%LOCALAPPDATA%\Programs\MatStream Connect`.
2. In MatStream Manage, create an [API key for the destination workspace](../../admin/api-keys.md). Copy its Client ID and one-time secret.
3. In Connect, enter the destination workspace address, choose **API key login**, and enter that key. Use **Remember me** if it should reconnect after restart.
4. Confirm Connect shows the intended workspace and leave it running when processing jobs.

The API key belongs to the workspace. It does not impersonate its creator or bypass user permissions. Each job supplies the initiating Autodesk email; MatStream checks that person's account and publishing rights. That user must be able to perform the same actions manually in MatStream.

<!-- Media: job-processor-connect-login; show the API-key tab using example values and a masked secret. -->

## 3. Select the tested rules

1. Put the drawing and model rules, with their supporting files, in a permanent folder accessible to the Job Processor Windows account.
2. Open **Tools → MatStream → iLogic rules** in Vault Client on that computer.
3. Set **Drawing iLogic rule** to `MatStream_PublishDrawing.iLogicVb`.
4. Set **Model iLogic rule** to `MatStream_PublishModel.iLogicVb` and save.

These are the two worker settings. The rules select their Import Profile names; Connect selects the destination workspace and authentication. Manual publishing before release is always allowed for checked-in files, and validation-only is always off.

## 4. Check account capture and permissions

On every submitting or releasing Vault Client:

1. Sign into Autodesk in Vault Client.
2. Open **Tools → MatStream → Release account status** and check the displayed Autodesk email.
3. Check that this email identifies the intended MatStream user in the destination workspace.
4. Give a regular Vault user **Object Get Attributes** and **Object Set Attributes**, along with the ordinary file/lifecycle permissions required for their work.

The extension automatically follows the configured lifecycle jobs and stores the releasing Autodesk account in Vault attributes. There are no local enable switches or transition selectors. The Vault account running Job Processor can differ from the person initiating the publication.

## 5. Test a manual Vault job first

1. Check in a model or drawing with its complete reference set.
2. Right-click it and choose **MatStream → Publish (job processor)**. Multiple selected models/drawings are supported.
3. Open the Job Queue, then start or resume Job Processor.
4. Check successful completion and Connect's Activity log.
5. In MatStream, check the executing user, model metadata/previews, and, for a drawing job, its PDF and BOM.

This works for checked-in Work in Progress files. It does not change their Vault lifecycle state or automatically release them in MatStream. Individually queued parts with both identifiers empty complete successfully with a **Skipped** result.

## 6. Configure automatic publishing on release

Using Vault's normal lifecycle administration, add the appropriate job under **Custom Job Types** on each transition into a released state that should publish:

| Files | Custom Job Type | Result |
|---|---|---|
| IPT / IAM | `MatStream.PublishReleasedModel` | Model metadata and enabled thumbnail/GLB previews; no assembly BOM extraction. |
| IDW | `MatStream.PublishReleasedDrawing` | Drawing PDF and drawing parts list attached/imported against the referenced model's item. |

For example, add the model job to a model lifecycle's **Work in Progress → Released**, and the drawing job to the drawing lifecycle's **For Review → Released**. Select transitions appropriate for your own lifecycles; the names are examples, not required configuration values.

Save the transition and lifecycle dialogs. Capture follows those Custom Job Types automatically; it does not remove them or submit a second lifecycle job.

<!-- Media: vault-lifecycle-custom-job-types; show a model transition and a drawing transition. -->

## 7. Verify the first release

Release one model, then one drawing, with Job Processor running. Check that each job has the initiating Autodesk email and publishes to the workspace shown in Connect. Compare the resulting PDF and BOM with the exact drawing you released. Test revisions and project freezing separately before adopting a production workflow.

If no job appears, check the lifecycle Custom Job Type and that Job Server is enabled. If a job stays pending, check that Job Processor is running, resumed and recognizes the custom job type. For a failed job, inspect its result and Connect activity before submitting another publication.

[Try the complete Lube Oil System sample](../lube-oil-system-sample.md) or return to the [Inventor overview](index.md).
