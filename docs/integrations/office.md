# Word and Excel

Publish the open Word document or Excel workbook to MatStream as a PDF. A macro makes the PDF and hands it to [MatStream Connect](matstream-connect.md).

A workspace administrator first runs **Set up workspace → Extensions → Word and Excel documents** in MatStream Manage. This adds the **Office Document** import profile and offers both macro files for download.

## Install the macro

=== "Word"

    1. Press **Alt+F11**, select **Normal** in the project list, then choose **File → Import File**.
    2. Select **MatStream_PublishDocument.bas** and save with **Ctrl+S**.

=== "Excel"

    1. If you have no Personal Macro Workbook yet, choose **View → Macros → Record Macro**, store the macro in **Personal Macro Workbook**, press **OK** and stop recording.
    2. Press **Alt+F11**, select **PERSONAL.XLSB** in the project list, then choose **File → Import File**.
    3. Select **MatStream_PublishWorkbook.bas** and save with **Ctrl+S**.

To add a button, open **File → Options → Quick Access Toolbar**, choose commands from **Macros** and add **MatStreamPublish**.

If Windows marks the downloaded file as blocked, or your organisation does not allow macros, ask your IT administrator.

## Publish

1. Start MatStream Connect, sign in and check the active workspace.
2. Save the document or workbook.
3. Run **MatStreamPublish**.
4. Check the result in Connect's **Activity** window.

**MatStreamCheck** makes the PDF and metadata JSON, opens their folder and shows the values, without publishing.

A new file name creates a document. Publishing the same file name again updates that document and adds a file version. An Excel PDF contains every visible sheet, using each sheet's print area and page setup.

## Values

The values come from **File → Info → Properties → Advanced Properties**.

| Document property | MatStream |
|---|---|
| File name, as `.pdf` | Name |
| Custom **Document Number** (or **Document No**) | Reference Name |
| **Title**, with **Description**, **Subject** or **Comments** | Description |
| Custom **Revision** (or **Rev**) | Revision |

Every other property with a value is sent under its own name. To use one, open **Configuration → Import Definitions → Office Document**, upload the check's JSON under **Source metadata** and add a mapping. Category, lookup rules and mappings can be changed there.

The property names the macro looks for, and the profile name, are settings at the top of each macro.
