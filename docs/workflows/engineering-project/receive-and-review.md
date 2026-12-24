# Warehouse and Quality — Receive goods and review supplier documents

Keep physical delivery and document acceptance visible separately. Both may be needed before material can be used in production.

**Required Vendor Documents (RVDs)** are the supplier drawings, manuals, certificates and other documents required for the purchase.

## Receive the goods

1. Open the relevant purchase order and its receiving action.
2. Compare the delivery with the order: item, specification, quantity, unit and identification.
3. Record the quantity that actually arrived and the storage location.
4. Record shortages, damage or other discrepancies for the responsible team.
5. Check the resulting stock and the material allocated or reserved for the project.

A reservation sets material aside for a requirement. Stock must match the item and revision required by the released project. Identify uncertain stock before allocating it for use.

## Review the supplier documents

1. The supplier uploads documents against the appropriate purchase-order-line requirements through the available supplier workflow.
2. Quality opens the line's **RVD** tab and reviews each required file.
3. Record the acceptance or rejection using the configured lifecycle actions.
4. Check **Documentation Status** under the line's **Required vendor documents** section. Use **Refresh status** after new files or decisions.
5. Follow up any missing, rejected or incomplete evidence.

A replacement document needs review again. Its earlier version's acceptance does not automatically approve the new file.

The line's **Technical completion** section explains whether it can become Complete. The configured check considers full delivery, current accepted supplier documents and any **Completion Hold**. Payment approval and payment recording remain separate.

## Handle an unsuitable item

Stop use of the affected material and record a **Non-conformance**. Identify the original requirement and order line, describe the problem and set the appropriate hold on the affected production prerequisite.

If replacement is required, use the configured replacement workflow to raise its MR and purchase order. Warehouse records the replacement receipt; Quality checks its specification and required documents. Record the agreed disposition of the original goods.

Before collection, confirm that the replacement is accepted, correctly allocated and available at the recorded location. Record the collection through the replacement workflow. Keep one allocation for the same physical material, then clear the affected hold only when the issue is resolved and check production readiness again.

Continue with [Build and inspect the work](build-and-inspect.md).
