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

### Assign tags to items

A tag on the P&ID does not say which model you are going to buy. In your project you assign each tag to the item that covers it, on that item's **Assigned Tags** tab.

1. In Explorer, select the item in your project.
2. Open the **Assigned Tags** tab below the list. If you do not see it, click the gear at the right of the tabs and tick **Assigned Tags**.
3. Choose **Add**.
4. Tick the tags this item covers, and choose **Add**.

The tags now show under the item in Explorer. To see them in one column, add the **Tags** column to the list. A tag can be on one item only.

<!-- AI: The Assigned Tags tab is installed for items by the AutoCAD drawings option in MatStream Manage. Tags can be assigned to a row inside a project only, and the P&ID must be placed in that project. A tag cannot be assigned to another tag. Assigning makes a project line for the tag, and for the item when its row was still inherited. It needs permission to change the row; a released row gets a new version. A different number of tags and pieces only gives a yellow Compliance warning. -->

### Find the tag you need

The **Add** window lists the tags in your project that are not assigned yet. Type in **Search** to narrow the list.

- **Look in** shows where the tags come from. It starts as the whole project.
- Choose **Edit filter** to look in certain folders only, with **Browse…**, or to list certain **Entity categories** only. Choose **Save filter**. MatStream remembers this for you, for each project.
- Tick **Show assigned tags** if you miss a tag. The **Assigned to** column shows which item has it.

A tag that is already assigned cannot be ticked. To move it, go to that item, remove the tag there, and add it to the right item.

<!-- AI: Only folders inside the project can be chosen. A folder counts when the P&ID, or the tag's own project line, is somewhere below it. With no category ticked all tag categories are listed. Search also looks in Assigned to, which shows the item name with its folder in brackets. -->

### Remove a tag

On the **Assigned Tags** tab, tick the tag and choose **Remove**. The tag is removed straight away. It stays in the project with its values, and you can assign it again.

<!-- AI: A tag row shown under its item cannot be deleted there. Remove it on the Assigned Tags tab, or delete the tag under its P&ID. -->

### Serial numbers and other details

Each tag has its own values, such as **Serial Number**. Select the tag under its item and fill in the value under **User Properties**.

**Is it already ordered?** The **Ordered Qty** column of the item in the list also counts what was ordered for its assigned tags. An item with quantity 2 and one ordered tag shows Ordered Qty 1.

To see these values on the **Assigned Tags** tab, choose the columns button at the top right of the list and tick them. Right-click a column header to set **Conditional formatting**, for example to colour an empty serial number.

<!-- AI: The column chooser offers the properties assigned to the tag categories, and Ordered Qty. The chosen columns are remembered for each user. A conditional formatting rule applies to everyone in the workspace. The Ordered Qty of the row that covers the tags includes what was ordered for those tags, plus anything ordered for the row itself. It is calculated each time, from purchase orders on requirements raised for the tag; a requirement without a purchase order does not count. Planning and new requirements do not yet subtract tags. -->

### Check for differences

Add the **Compliance** column in Explorer to see which project lines no longer agree with the P&ID. It shows an icon. Point at the icon to read what is wrong. When you select such a line, **System Properties** shows the same icon on the **Compliance** line. Point at it to read the text.

| Icon | What it means |
|---|---|
| Red | The tag was removed from the P&ID, or the line has another item than the tag on the P&ID. |
| Yellow | A value differs, the drawing changed after the line was released, or the quantity and the tags do not match. |

**Quantity and tags:** an item with tags needs one tag for each piece, and a tag itself is one piece. MatStream only compares quantities counted in pieces, and says nothing about items without tags.

An empty cell means there is no difference. The icons only show a difference: they do not stop you from releasing or ordering.

<!-- AI: The tooltip texts are "Removed from P&ID" and "Item differs from the P&ID" (red, blocking), "<property> differs: line <value>, P&ID <value>" and "<property>: released <value>, P&ID now <value>" (yellow, warning). With several differences the icon takes the most serious colour and the tooltip lists one per line. Compliance is a system column calculated when the list is loaded; it only reports and changes nothing. Its text, starting with a warning sign, is what filtering, export and conditional formatting use. An item chosen on a project line is not a difference while the tag on the P&ID names no item. The quantity messages are "Quantity <pieces>, but <number> tags assigned" and "A tag is one piece, quantity is <pieces>". Pairs and dozens are counted in pieces; rows measured in length, weight or volume are skipped. -->