# Project team — Organise the project documents

A project **File Occurrence** can refer to a document in the **Library**. These records have their own properties and states. Use the same working document for later replacements rather than creating another copy for every issue.

## Reserve a document before its file is ready

1. In **Explorer**, open the project and **Engineering Documents**.
2. Choose **New**, select **File Occurrence** and enter the intended filename, including `.pdf`.
3. Choose **OK**, then open **General**.
4. Enter **Description**, for example **Foundation calculation**.
5. Select an **Owner** from the workspace users, then choose **Save & Close**.

For example, `P00001-CALC-001.pdf` reserves a place for a calculation. It does not create the calculation or its PDF. **Attached File** remains empty until a file is provided.

For the walkthrough, you can leave the calculation reserved while you generate and transmit the Document Index. Use a separate test document for the upload exercise below if you want to check both paths.

## Attach the actual file

1. Open the reserved document and select **Attached File**.
2. Use **Browse** or drop the file in the drop area.
3. Complete the Library category choice if asked. Use the intended document category, such as **Controlled Document**.
4. Reopen the record and check the attached PDF.
5. Follow **Linked record** to check the Library document.

The category controls allowed file extensions. A rejected upload leaves an existing file available.

<!-- AI: Inspect the current upload UI and file policy before acting. An unlinked reserved File Occurrence is not proof that a Library definition exists. Normal document upload/generated-output saving creates or uses the appropriate definition/reference. Do not simulate attachment through SQL or create unrelated duplicate definitions. Preserve IDs, links and file history. -->

## Set responsibility and check the revision

Check **Owner** on both the project File Occurrence and Library document. An inherited Owner can satisfy the release check. A local project Owner can override an inherited value; clearing the override restores inheritance.

The project File Occurrence's Owner receives the returned-review follow-up task. If it has no Owner, MatStream uses the Library document's Owner.

A **version** records a saved change. A **revision** identifies a formal issue, such as A or B. Changing a revision label does not change the PDF's contents.

Continue with [Choose who receives the documents](distribution-channels.md).
