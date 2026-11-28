# Publish from Inventor

Use this setup to publish from the Inventor computer you work on. Vault is optional. Files managed in Vault Basic or Professional can use this route once you have obtained them locally through your normal Vault workflow.

## 1. Install on the Inventor workstation

| What | Where | What to do |
|---|---|---|
| Autodesk Inventor | Your CAD workstation | Install the Inventor version required by your files. The Lube Oil sample uses Inventor 2025 or later. |
| MatStream Connect | The same workstation, under your Windows account | Follow [Connect installation](../matstream-connect.md#installation). The recommended folder is `%LOCALAPPDATA%\Programs\MatStream Connect`. |
| Shared Inventor iLogic rules | A permanent local folder on that workstation | [Download the rules](../../downloads/MatStream-Inventor-iLogic.zip) and extract them together, for example to `%LOCALAPPDATA%\MatStream\iLogic`. |

You do not need a Job Processor, a MatStream Vault extension or a workspace API key for this desktop setup.

## 2. Prepare the workspace

A workspace administrator performs this once:

1. Open the workspace setup wizard in **MatStream Manage**.
2. Select **Integrations → Autodesk Inventor / MatStreamConnect** and apply the setup.
3. In the workspace, open **Configuration → Import Definitions**. Check that **Inventor Model Item** and **Inventor Parts List** exist and are enabled.
4. Review their lookup rules, mappings and automations. These determine how incoming files reuse or create MatStream items and which categories and properties are applied.

Rerunning setup preserves existing profile customizations. Your publishing account must have the normal permissions to create/update the target records and upload their files.

## 3. Configure Inventor's external rules

1. In Inventor, open **Tools → Options → iLogic Configuration**.
2. Add the folder containing the extracted rules to **External Rule Directories**.
3. Open the iLogic browser and select **External Rules**.
4. Check that **MatStream_PublishModel** and **MatStream_PublishDrawing** are available. Keep the supporting rule files in the same folder.

<!-- Media: inventor-external-rule-directories; show the folder setting and External Rules browser. -->

The profile names are stored in the rules. `ModelImportProfileName()` selects **Inventor Model Item** in both main rules; `BomImportProfileName()` selects **Inventor Parts List** in the drawing rule. Change these functions only if your workspace uses different profile names. Maintain the mappings and automations in MatStream itself.

## 4. Sign into Connect

1. Start **MatStreamConnect.exe** and keep it running.
2. Enter your workspace address, such as `https://app.matstream.com/w/<your-workspace>`.
3. Select **User login** and sign in as yourself.
4. Confirm that Connect shows the intended workspace before publishing.

Use User login for this first interactive test. The [Autodesk Vault Integration Workflow](../../workflows/autodesk-vault-integration/index.md) uses a workspace API key and the initiating user's captured email instead.

## 5. Publish one model

1. Open a saved `.ipt` or `.iam` file with all its references available.
2. Run **MatStream_PublishModel** from **External Rules**.
3. Check Connect's Activity log.
4. In MatStream Library, open the resulting item and check its metadata, category and enabled thumbnail/3D preview.

The model rule does not create a BOM. A model whose **Part Number and Stock Number are both empty** is skipped before it is sent to Connect.

## 6. Publish one drawing

1. Open a saved `.idw` with a parts list and resolved model references.
2. Run **MatStream_PublishDrawing**.
3. Check the result in MatStream: the PDF should be a Drawing document linked to the referenced model's item, with the drawing's parts-list rows imported as its BOM.
4. Compare the quantities and units with the drawing, then repeat the publication to check that your lookup rules reuse the intended items.

Publishing runs immediately; there is no validation-only switch. It does not by itself release MatStream items or procurement demand unless you configured a profile automation to do so.

<!-- Media: inventor-publish-drawing; show the rule, Connect activity and the resulting PDF/BOM. -->

## Next step

Use the [Lube Oil System sample](../lube-oil-system-sample.md) for a complete exercise, including three unnamed parts that demonstrate skipping. If desktop publishing is correct and your Vault edition supports jobs, continue with the [Autodesk Vault Integration Workflow](../../workflows/autodesk-vault-integration/index.md).
