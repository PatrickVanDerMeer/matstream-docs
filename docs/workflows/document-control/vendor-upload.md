# Supplier — Upload the documents

## Through the supplier portal

1. Open the PO portal link and sign in with the invited email address.
2. Select **Required Vendor Documents** and identify the requirement for the intended order line.
3. Use **Upload file** for that requirement and select the requested file.
4. Wait for success and check the filename and submitted state.
5. Repeat for the other requirements.

A submitted file still needs acceptance. Do not upload one certificate against another order line just because the requirement names match.

## When your team receives the file another way

An authorised workspace user can fulfill the same requirement directly in MatStream:

1. Open **Document Control → Supplier Documents**.
2. Filter by project, supplier or Purchase Order.
3. Find the requirement and choose **Upload file**.
4. Select the file, submit it and check the result.

This follows the same requirement and file history. It does not automatically accept the file. **Open details** lets you inspect the requirement and its submitted document.

<!-- AI: SupplierDocumentsView uses IDocumentService.UploadFileToDocumentAsync, not a separate storage shortcut. The reusable Library RVD definition is a requirement template and must never receive the supplier upload. Repeated requirement definitions on different PO lines remain distinct obligations. Honor file-extension policy, FileUpload, entity update, modify guard, workspace and record access. -->

Continue with [Review and follow up](vendor-review.md).
