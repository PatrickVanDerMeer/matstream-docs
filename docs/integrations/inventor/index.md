# Autodesk Inventor / Vault

Set up the common MatStream configuration once, then start publishing directly from Inventor. If you use Vault Professional, continue with Job Server setup and Vault Client publishing. All three workflows use the same workspace configuration, MatStream Connect application and shared iLogic rules.

## 1. Set up the MatStream workspace

1. Open <a href="https://manage.matstream.com" target="_blank" rel="noopener noreferrer" title="Opens in a new tab">MatStream Manage</a> and select or create the destination workspace.
2. Open **Setup Wizard** and select **Integrations → Autodesk Inventor / MatStreamConnect**.
3. Apply setup, then review the configuration in MatStream.

[![Select the Inventor integration in the workspace setup wizard](../../images/inventor-integration/01-manage-inventor-setup-cropped.png)](../../images/inventor-integration/01-manage-inventor-setup-cropped.png)

The wizard prepares:

- **Categories:** Part, Assembly, Weld Assembly and Drawing for Library items; Project and BOM Position for using those items in projects.
- **Lifecycles:** Engineering and Procurement lifecycles for project BOM positions. Publishing a Released Vault file does not automatically release project items for procurement.
- **Import Profiles:** **Inventor Model Item** handles model information, matching and category mapping for both model and drawing publishing. **Inventor Drawing** publishes a PDF and drawing metadata without a parts list. **Inventor Parts List** imports drawing parts-list rows as the assembly BOM.
- **BOM positions:** **POS → Position (position on parent)** stores the drawing position in **Pos Nr** on a **BOM Position** occurrence, separate from the shared Library item. The profile's **Parts List (BOM)** tab controls the source column, position category and text property.
- **Display tabs:** the **3D** viewer and the **Bill of Materials (BOM)** tab used by the Engineering Project setup. The BOM tab is assigned to Assembly and Weld Assembly.

Lookup rules, mappings, automations and preview optimization remain configurable in the Import Profiles. Existing administrator customizations are preserved when setup is rerun. This wizard configures MatStream; it does not configure Vault categories or lifecycle transitions.

Give publishing users workspace access and the permissions needed to create or update the relevant items and files. Publishing applies the initiating user's permissions, including when a worker uses an API key.

## 2. Download the shared components

| Download | Purpose |
|---|---|
| [MatStream Connect](../matstream-connect.md#installation) | Background Windows application that sends files and information to MatStream. |
| [Shared Inventor iLogic rules](../../downloads/MatStream-Inventor-iLogic.zip) | Six rule files used by both Inventor and Job Processor. |
| [Inventor CAD sample](../inventor-cad-sample.md) | Example project with 3 assemblies, 24 parts and 2 drawings, for Inventor 2025 or later. Inventor 2025.5 is the recommended baseline. |
| [Vault extensions with source](../inventor-downloads.md#vault-extension-and-worker-packages) | Additional components for Vault publishing; choose the package matching each Vault Client or Job Processor. |

The Vault packages include the shared rules too. Use one current set of rules and keep all supporting files together.

## 3. Install Connect and copy the rules

On each computer that publishes directly or processes publishing jobs:

1. Extract the **entire Connect ZIP** to a permanent folder. The recommended folder is:

    ```text
    %LOCALAPPDATA%\Programs\MatStream Connect
    ```

2. Run **MatStream Connect.exe** from that folder once. Keep the other files and folders beside it. Connect [updates itself](../matstream-connect.md#updates) from then on.
3. Extract all four `.iLogicVb` files together to a permanent folder, for example:

    ```text
    %LOCALAPPDATA%\MatStream\iLogic
    ```

4. Keep Connect running in the system tray while publishing. Run it under the same Windows user as Inventor, Vault Client or Job Processor on that computer.

Vault Client computers also need Connect for capturing the submitting or releasing user's identity. They only need local iLogic files if they also publish directly from Inventor or run Job Processor.

The main rules are **MatStream_PublishModel.iLogicVb** and **MatStream_PublishDrawing.iLogicVb**. The drawing rule detects the parts list automatically: **Inventor Drawing** handles PDF + drawing metadata when none exists; **Inventor Parts List** handles the existing model/PDF/BOM route using **Inventor Model Item** when a parts list is present. If you rename a profile, update its name in the rule copies. Maintain item lookup, mappings and automations in MatStream's Import Profiles.

<span id="4-choose-your-publishing-workflow"></span>

## 4. Continue with the integration workflows

Start with **Inventor publishing** to publish models, PDFs and BOMs using the shared rules. If you use **Vault Professional**, continue with **Job Server setup**, then **Vault Client publishing**. These extend the Inventor integration with queued publishing; you can keep publishing directly from Inventor too.

| Step | Continue with |
|---|---|
| **1. Publish directly from Inventor** | [Autodesk Inventor Integration Workflow](desktop-publishing.md): sign into Connect using User login, open the sample project, configure Inventor's external rule directory and publish models and drawings. No workspace API key is required. |
| **2. Add Job Server publishing — Vault Professional** | [Autodesk Job Server Integration Workflow](job-server.md): install the worker, create a workspace API key, configure the API key login tab in Connect and select the same rules. |
| **3. Publish from Vault Client — Vault Professional** | [Autodesk Vault Integration Workflow](vault-client.md): check in the sample, install the client extension, sign into Connect using User login and publish manually or on a lifecycle change. Both routes use the Job Processor configured in step 2. |

For Inventor without Vault Professional, including Vault Basic, use the first workflow. With Vault Professional, follow all three in order. One Connect application can save both **User login** and **API key login** credentials. Manual Inventor publishing uses User login; Job Processor publishing uses the API key with the initiating user captured in the job. The child workflows explain their specific configuration and publishing steps without repeating the shared setup.

!!! info "The drawing supplies the BOM"
    The model rule publishes metadata and enabled thumbnail/GLB previews. The drawing rule publishes PDF + drawing metadata when no parts list exists, and automatically includes the parts list as the referenced model's BOM when one exists. Retrieving assembly BOMs through Job Processor caused **E_FAIL** errors during testing, particularly with instance properties, virtual items and complex BOM structures, so the model rule does not extract the assembly BOM.

## What each component does

| Component | Purpose |
|---|---|
| **Inventor** | Opens the CAD files and runs the iLogic rules during desktop publishing. |
| **iLogic rules** | Read model information, export previews, and export a drawing's PDF and parts list. The rules select the Import Profiles. |
| **MatStream Connect** | Sends manual publications using User login and Job Processor publications using the configured API key and captured initiating user. It is also used outside Inventor. |
| **Import Profiles** | Control matching, field mappings, categories, automations and 3D optimization inside the workspace. |
| **Vault Client extension** | Adds the publishing command and captures the signed-in MatStream Connect user for Vault jobs. |
| **Job Server / Job Processor** | Vault queues the job; Job Processor runs the tested rule using Inventor Server and hands the result to Connect. |

Models publish metadata and enabled thumbnail/GLB previews. **The drawing's parts list supplies the BOM**; the model-publishing rule does not extract an assembly BOM.


## Reference

- [Import Profiles, PDF and BOM details](../inventor-bom.md)
- [Legacy 3D-only rule and check-in previews](../inventor-3d-model.md)
- [MatStream Connect login and general settings](../matstream-connect.md)
