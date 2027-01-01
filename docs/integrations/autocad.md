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
3. The routine also writes **P00001-PID-001.pdf** in that same folder, and the tag list **P00001-PID-001_tags.csv**. See [P&ID tags](#pid-tags).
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

On **Lookup**, select **Library**. Add a condition with **PDF File Name** as the incoming JSON field, **Equals** as the operator, and **Name** as the MatStream field. For this example, the incoming value is **P00001-PID-001.pdf**, including the extension. You can select these fields directly in Lookup; no write mapping is required to search.

<!-- AI: The AutoCAD Drawing profile installed by MatStream Manage searches the Library only and reports an error when nothing matches, so publishing never updates a project copy of a drawing. A P&ID tag list can only be linked to a Library drawing. A workspace set up earlier may still search Library and Explorer; an administrator changes this by hand, because running setup again keeps existing settings. -->

Searches span the current workspace. For an update-only workflow, select **Report an error; do not create an item** when no lookup finds an item. Unresolved multiple matches must report an error rather than select an arbitrary document.

**Mappings** controls the values written after finding an item. Keep drawing properties such as **Part Number → Reference Name** there. A **PDF File Name → Name** mapping supplies the name if the profile is later configured to create new items; it does not determine the incoming field used by Lookup. **Drawing File Name** remains the drawing basename without an extension.

Review lookup rules and mappings before saving. See [Import Definitions](../features/import-definitions.md) for the full profile editor.

## Before publishing

Start [MatStream Connect](matstream-connect.md) and check its active workspace carefully. `MATSTREAMPUBLISH` uses the automatic output folder under `%TEMP%\MatStream\AutoCAD\`, unless `ms:output-dir` has been configured in the routine. It does not display the check command's Save As dialog.

`MATSTREAMCHECK` and `MATSTREAMPUBLISH` share their file-generation routine; only publishing sends the result through Connect. A successful local check verifies the generated files, but does not verify the connection, matching rules or update in MatStream.

## P&ID tags

Publishing a P&ID also sends the tags on it: the instruments, equipment and components. You find them in MatStream on the drawing's **Tags** tab.

<!-- AI: The tags need the Import Profile "AutoCAD Tags" (type AutoCAD Tag List), installed by the AutoCAD drawings option in MatStream Manage. Without an enabled profile of that name the PDF is still published, and Connect logs that the tags were not published. The drawing must already exist in the Library. Each tag is a record with the properties Tag Number, Function and Source ID, linked to the drawing version; it is not a catalog item and not part of the drawing's structure. The record is named after the drawing and the tag number, for example "P00001-PID-001 TG-101". -->

### Draw the tags

Use a tag block whose name starts with **MTS-TAGNUMBER**, or the block **TAG NR L**. Fill in these attributes:

| Attribute | What to enter |
|---|---|
| `TAGNUMBER` | The tag number, for example TG-101 |
| `DESCRIPTION` | What the tag does. MatStream shows it as **Function** |
| `TYPE` | `INSTRUMENT`, `EQUIPMENT` or `COMPONENT` |

<!-- AI: Block names and attribute tags are settings at the top of MatStream_PublishDrawing.lsp (ms:tag-blocks, ms:tag-number, ms:tag-description, ms:tag-type). On the TAG NR L block the tag number attribute is TAG_NR. with the dot. TYPE decides the category: INSTRUMENT gives Instrument Occurrence, EQUIPMENT gives Equipment Occurrence, COMPONENT gives Component Occurrence. An administrator can change these on the AutoCAD Tags profile. -->

### Publish the tags

1. Make sure the P&ID is already in the Library.
2. Enter **MATSTREAMPUBLISH** in AutoCAD.
3. Check the **Activity** log in MatStream Connect. It shows how many tags were added or updated, and any warnings.

The tags are sent after the PDF. If something is wrong with the tags, the PDF is still published.

AutoCAD warns you about a tag block without a tag number, and about a tag number that is used twice. A tag without a number is not published. A tag number used twice is published, so correct it in the drawing.

<!-- AI: A row without a tag number or source ID is not published and never removes an existing tag. A missing or unknown TYPE gives a record in the Base category, which moves to the right category when the type is corrected and published again. Changing one known type to another does not change the category; Connect shows a warning. The tag list is a CSV with the columns SOURCEID, TAGNUMBER, DESCRIPTION and TYPE; SOURCEID is the AutoCAD handle of the block. -->

### When the drawing changes

Publish the drawing again. MatStream updates the tags:

- A new tag block adds a tag.
- A changed tag number or description updates the same tag.
- A tag you removed from the drawing is no longer on the new drawing version. Earlier versions still show it.
- A tag you added by hand on the **Tags** tab stays.

<!-- AI: A tag is recognised by the handle of its block, so renumbering keeps the same record. A block that was erased and inserted again, or a copy of a removed one, is treated as the same tag when it has the same tag number. A copied block that still has its original gets a new record. If the latest drawing version is released or otherwise frozen and the set of tags changes, MatStream creates a new drawing version. -->

### Tags in a project

1. In Explorer, add the P&ID from the Library to a folder in your project.
2. Expand the drawing in the list to see its tags.

The tags follow the Library drawing by themselves. As soon as you change something on a tag, such as linking an item to it, the project gets its own line for that tag. The line still takes its tag number and function from the drawing until it is released.

<!-- AI: Until a project line exists the tag rows are inherited from the Library drawing and nothing is stored in the project. The first change to a tag row creates the line under the placed drawing, which refers to the Library tag through the Source Tag property and inherits Tag Number and Function. The placed drawing must be inside exactly one project. A released line keeps the values of the tag version it was made from. Publishing creates no project lines, material requirements or demand. -->

### Check for differences

Add the **Compliance** column in Explorer to see which project lines no longer agree with the P&ID:

| Message | What it means |
|---|---|
| Removed from P&ID | The tag is no longer on the drawing. The project line is kept. |
| A value differs | The project line has its own value. |
| Released value, and what the P&ID shows now | The drawing changed after the line was released. |
| Item differs from the P&ID | The line has another item than the tag on the P&ID. |

An empty cell means there is no difference.

<!-- AI: The exact messages are "Removed from P&ID", "<property> differs: line <value>, P&ID <value>", "<property>: released <value>, P&ID now <value>" and "Item differs from the P&ID", prefixed with a warning sign. Compliance is a system column calculated when the list is loaded; it only reports and changes nothing. An item chosen on a project line is not a difference while the tag on the P&ID names no item. -->
