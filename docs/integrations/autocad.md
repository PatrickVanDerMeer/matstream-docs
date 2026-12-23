# AutoCAD drawings

Use **MatStream_PublishDrawing.lsp** to prepare a drawing PDF and its metadata for MatStream. Keep the native DWG in Vault; this workflow publishes the PDF to MatStream.

## Load the routine

1. Save your drawing with its intended name, for example **P00001-PID-001.dwg**.
2. Load the current **MatStream_PublishDrawing.lsp** using AutoCAD's **APPLOAD** command. Reload it after updating the routine.
3. Check the drawing properties and title-block values before generating the files.

Use the commands below. Internal functions such as `ms:write-json` are not AutoCAD commands.

| Command | What it does |
|---|---|
| `MATSTREAMCHECK` | Opens a JSON Save As dialog, then creates the local PDF and metadata JSON. It does not send anything to MatStream. |
| `MATSTREAMPUBLISH` | Creates the PDF and metadata JSON in the automatic output folder, then hands them to MatStream Connect. |

## Create a metadata template with MATSTREAMCHECK

1. Enter **MATSTREAMCHECK** in AutoCAD.
2. The Save As dialog opens in your Windows Temp folder (`%TEMP%`) by default. Save the metadata as **P00001-PID-001_meta.json**, or choose another folder. If `ms:output-dir` is configured in the routine, that folder is offered instead.
3. The routine also writes **P00001-PID-001.pdf** in that same folder.
4. Press **F2** to view AutoCAD's command history if you need the full paths. The routine prints both the PDF and JSON paths.

Cancelling the Save As dialog stops the check without writing either file. The dialog confirms replacement of an existing JSON file. If the companion PDF already exists, confirm its replacement at the command line; the default answer is **No**.

If you change the JSON filename, the companion PDF uses its basename with a trailing `_meta` removed, followed by `.pdf`. For example, `P00001-PID-001_meta.json` produces `P00001-PID-001.pdf`. The **PDF File Name** metadata value follows the actual companion PDF filename.

## Open the JSON under Source metadata

1. In the intended MatStream workspace, open **Configuration → Import Definitions → AutoCAD Drawing**.
2. On **Profile**, find **Source metadata** and choose **Upload metadata template**.
3. Select **P00001-PID-001_meta.json** from the folder you chose in AutoCAD.
4. Check the detected fields, including **PDF File Name**. They are available in the source-field dropdowns on **Lookup** and **Mappings** while editing the profile.

Choose the **JSON**, rather than the PDF or DWG. Reading the template detects field names; it does not change or save the profile's mappings or publish a document. Detected fields are available for the current editing session.

## Match the full document Name

On **Lookup**, select **Library and Explorer**. Add a condition with **PDF File Name** as the incoming JSON field, **Equals** as the operator, and **Name** as the MatStream field. For this example, the incoming value is **P00001-PID-001.pdf**, including the extension. You can select these fields directly in Lookup; no write mapping is required to search.

Searches span the current workspace. For an update-only workflow, select **Report an error; do not create an item** when no lookup finds an item. Unresolved multiple matches must report an error rather than select an arbitrary document.

**Mappings** controls the values written after finding an item. Keep drawing properties such as **Part Number → Reference Name** there. A **PDF File Name → Name** mapping supplies the name if the profile is later configured to create new items; it does not determine the incoming field used by Lookup. **Drawing File Name** remains the drawing basename without an extension.

Review lookup rules and mappings before saving. See [Import Definitions](../features/import-definitions.md) for the full profile editor.

## Before publishing

Start [MatStream Connect](matstream-connect.md) and check its active workspace carefully. `MATSTREAMPUBLISH` uses the automatic output folder under `%TEMP%\MatStream\AutoCAD\`, unless `ms:output-dir` has been configured in the routine. It does not display the check command's Save As dialog.

`MATSTREAMCHECK` and `MATSTREAMPUBLISH` share their file-generation routine; only publishing sends the result through Connect. A successful local check verifies the generated files, but does not verify the connection, matching rules or update in MatStream.
