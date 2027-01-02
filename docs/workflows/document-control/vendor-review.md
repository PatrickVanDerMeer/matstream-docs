# Quality — Review and follow up

Open **Document Control → Supplier Documents**. This ribbon sits between **Document Control** and **Settings (admin)** and lists requirements from issued Purchase Orders you can access.

## Find what needs attention

| View | What it shows |
| --- | --- |
| Outstanding | Everything not yet accepted, including missing files, replacements and files awaiting acceptance |
| Awaiting acceptance | Uploaded files that still need an acceptance decision |
| Accepted | Requirements with accepted submitted files |
| All | All listed requirements |

Use Project, Supplier, Purchase Order and Search to narrow the list. **Overdue only** uses the requirement's date. An undated outstanding requirement stays outstanding without being marked overdue. Use the shared **Columns…** chooser to select the information shown.

## Review a submission

1. Choose **Open details** for the intended requirement and read its attached submitted file.
2. Use the configured **Change State** process to accept or reject it.
3. Return to Supplier Documents and choose **Refresh**.
4. Check that the row appears in the appropriate view.
5. Ask for a replacement if rejected. After another upload, review the replacement before accepting it.

The PO line's **Documentation Status** summarizes its requirements. Use **Refresh status** there when needed. Receiving the goods does not automatically complete documentation.

<!-- AI: SupplierDocumentsService and PoDocumentationService must agree on frozen checklist facts and configured accepted/rejected states. Resolve the submitted Library file through its pinned submission link; a newer Library latest file is not proof of new evidence for that requirement. Unreadable underlying evidence must not leak through rows/counts. Draft POs are excluded; received/closed issued POs may still have documentation obligations. -->

## Administrator setting

Open **Settings (admin) → Supplier Documents settings** to select the **Required date property**. The standard choice is **Forecast Submission Date**. Select **None** if no date should be used. To edit the date on requirements, the property must be assigned to their category.

If the overview is empty, check the filters, whether Purchasing configuration is installed, whether the PO has been issued, whether it has RVD requirements and whether you can read them. Do not add sample records merely to hide an empty view.

For the underlying PO-line process, see [Check documentation status](../engineering-po-documentation-status.md).
