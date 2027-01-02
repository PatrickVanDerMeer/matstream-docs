# Document Control — Create the Document Index List

The **Document Index List** reports documents in a Distribution Channel, including reserved documents. The index is itself a controlled project document, such as `P00001-DI-001.pdf`.

## Prepare the output document

1. Find the index File Occurrence in **Engineering Documents**, or reserve one.
2. Give it a clear **Description** and an **Owner**.
3. Add it to **Client** so the index itself appears in the channel's list.
4. Check the memberships' **Submission Code** and **Forecast Submission Date**, including the index's own membership.

For the first generated file, select the **Client** channel, open **Export**, select the Document Index List template and choose **PDF**. In **Save generated document**, select the existing project document under **MatStream document**. If it has no Library document, select **Controlled Document** under **Library category**, then **Save to MatStream**.

Do not choose **Create a new Library document** when you intend to update an existing index.

## Keep a template for this particular index

A **Custom Report Template** is a Library definition containing a real Word or Excel template and the report choices. Use a copy when this index needs its own layout or columns.

1. In **Library**, create a **Custom Report Template** with a name identifying this index.
2. Open **Report Template**, choose the Document Index standard template and select **Copy standard template**.
3. Set **Report source** to **Document Index from a Distribution Channel**, then select **Client**.
4. Review **Report filter**, **Header Data** and **Lines Data**, then choose **Save report template**.
5. Open the index File Occurrence's **Documents** tab and use **Add from Library** to link this template.
6. Open the linked template and confirm that **Output document** is the index you intend to update.

To change page layout, edit the template's attached Office file using the available editor and save it back to this template record. Check column widths, borders and row heights. Editing this copy leaves the standard workspace template available for other reports.

<!-- AI: Report Template behavior 30 is retained; the seeded display category is Custom Report Template, family Definition. Output Documents uses Association, not structural relocation. ReportTemplateEditor controls source/filter/mappings; layout resides in the attached Office file. Resolve the real configured ribbon and output association. Do not silently substitute default Export output for a run intended to use the linked copy. -->

## Generate and inspect the PDF

1. Save pending document and template changes.
2. On the linked template's report ribbon, choose **Create PDF**.
3. Wait for background processing and choose **Refresh** to check completion. Do not queue repeated copies while it is still processing.
4. Reopen the output's **Attached File** and view the result.

Check that all Client documents are present, including reservations and the index itself. Full names must be readable, every table row must have borders, and row heights should stay compact. Check revision, description, Submission Code and Forecast Submission Date.

Previous PDFs remain in **History**. The project, channel and template links should still refer to the same records.

For a released index, first [start its next revision](review-and-reissue.md#start-the-next-document-revision), then generate into the same output record.

Continue with [Release the documents](release-documents.md).
