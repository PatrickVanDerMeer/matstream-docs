# Autodesk Inventor

Publish Inventor model information, thumbnails and 3D previews, plus drawing PDFs and parts lists, to MatStream. Start with a desktop test. If you use Vault Professional, you can then run the same iLogic rules on Job Processor.

## Choose your setup

| I want to… | Start here |
|---|---|
| Publish from Inventor on my own computer | [Set up publishing from Inventor](desktop-publishing.md) |
| Use files managed in Vault Basic | Use the same [Inventor desktop setup](desktop-publishing.md). Get/check out files using your normal Vault workflow, then publish from Inventor. |
| Publish checked-in files from Vault Professional, manually or on release | Test the desktop route first, then follow the [Autodesk Vault Integration Workflow](../../workflows/autodesk-vault-integration/index.md). |
| Try a complete example | [Download and test the Lube Oil System](../lube-oil-system-sample.md) |

**Vault Professional provides the Job Server / Job Processor workflow. Vault Basic does not provide that route.** Vault Basic users can still publish from Inventor through Connect.

## What each component does

| Component | Purpose |
|---|---|
| **Inventor** | Opens the CAD files and runs the iLogic rules during desktop publishing. |
| **iLogic rules** | Read model information, export previews, and export a drawing's PDF and parts list. The rules select the Import Profiles. |
| **MatStream Connect** | Sends the exported information to its active workspace using the signed-in connection. It is also used outside Inventor. |
| **Import Profiles** | Control matching, field mappings, categories, automations and 3D optimization inside the workspace. |
| **Vault Client extension** | Adds the publishing command and captures the signed-in MatStream Connect user for Vault jobs. |
| **Job Server / Job Processor** | Vault queues the job; Job Processor runs the tested rule using Inventor Server and hands the result to Connect. |

Models publish metadata and enabled thumbnail/GLB previews. **The drawing's parts list supplies the BOM**; the model-publishing rule does not extract an assembly BOM.

## Recommended order

For a guided process with administrator/user responsibilities and checks between steps, follow the [Autodesk Inventor Integration Workflow](../../workflows/inventor-integration/index.md).

1. [Install Connect and configure Inventor](desktop-publishing.md).
2. Publish one model and one drawing, then check their Library records, PDF and BOM.
3. Optionally repeat with the [Lube Oil System sample](../lube-oil-system-sample.md).
4. If you use Vault Professional, follow the [Autodesk Vault Integration Workflow](../../workflows/autodesk-vault-integration/index.md) to publish manually or automatically on a lifecycle change.

The setup pages show where to install each component and the expected result at every stage. The [downloads page](../inventor-downloads.md) keeps the rule and sample downloads together.

## Reference

- [Import Profiles, PDF and BOM details](../inventor-bom.md)
- [Legacy 3D-only rule and check-in previews](../inventor-3d-model.md)
- [MatStream Connect login and general settings](../matstream-connect.md)
