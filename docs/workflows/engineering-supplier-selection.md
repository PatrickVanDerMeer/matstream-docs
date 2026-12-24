# Purchasing — Select a project supplier and agree terms

Choose the supplier on the project's **Material Requirement (MR)**. This keeps the agreement specific to that demand while leaving reusable Library offers available for other projects.

## Choose the offer and review the terms

1. Open **Purchasing → Pending Material Requirements (MR)** and select the requirement.
2. Under **Supplier selection and agreed terms**, open **Selected Supplier Source** and choose the intended offer.
3. Use **Choose columns** in the picker to show Supplier Item Number or other identifying fields when offers have similar names.
4. Save the selection, then review the copied supplier, offer version, price, currency, lead time and ordering information.
5. Edit the agreement fields to match the negotiated terms, including **Agreed Ordering Text**.
6. Select **Winning Supplier Quotation** where supporting evidence is available.
7. Check **Supplier Terms Agreed** after reviewing the values, then save.

Changing the selected source normally clears the previous quotation and agreement confirmation and supplies the new terms for review. Later unrelated edits preserve negotiated values rather than refreshing them from the catalogue.

## Create purchase orders

Select the reviewed MRs and choose **Procurement → Create Purchase Order**. Review the orders grouped by supplier and agreed currency, then check their lines, required dates, delivery details and document requirements before issue.

The PO line retains its MR coverage, agreed terms and selected offer version. The winning quotation file version is retained where supplied. An invalid source selection or unreviewed agreement needs correction before ordering.

For full-demand requirements, purchasing accounts for reserved, ordered and issued quantities and buys only the remaining shortage. A fully stock-covered requirement remains useful for production tracking even when it needs no PO. Use **Reserve from Stock** after receipt when remaining physical demand needs allocation.

## Administrator configuration

Open **Configuration → Automations → Purchasing: Prepare Agreed Supplier Terms**. Maintain the applicable MR and PO-line categories, agreement property mappings, source fields, term mappings and default currency.

**RequireSelection** controls whether the process requires an explicit supplier choice and reviewed terms. Review that policy before allowing any fallback to a catalogue source. Assign mapped fields to the applicable categories and keep one selection policy per MR category.

Configure field labels, editors, currencies, visibility and permissions through the ordinary configuration screens. The policy applies wherever its selected MR category is used.

Continue with [Procurement handover](engineering-procurement-handover.md) and [Supplier document uploads](engineering-supplier-document-uploads.md).
