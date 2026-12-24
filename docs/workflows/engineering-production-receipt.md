# Warehouse — Receive completed production

Finished-goods receipt adds the completed output of a Production Order to a real warehouse location. The receipt retains the item version produced by that order.

## Check the order and physical goods

1. Confirm that the goods have actually arrived at the warehouse.
2. Open the Production Order's **General → Finished goods warehouse receipt** panel.
3. Select **Production Receipt Location**, save, and reopen the current receipt check.
4. Choose **Check warehouse receipt**.
5. Review the production item, pinned revision, completed quantity, stock unit and destination location.

The order must be **Completed**, with its current completion and inspection checks satisfied. The source BOM/version and production item must identify the output consistently. A missing source version cannot be replaced by assuming the latest Library revision is correct.

## Post the receipt

When the checks qualify and the physical goods match, choose **Receive completed goods**. MatStream receives the completed output into the selected location and retains the order, item version, quantity and receipt history.

Repeating the same receipt does not post the output twice. Review an existing receipt before attempting another action or making a correction.

This action receives production output. It does not consume BOM inputs; record those through [Production material issue](engineering-production-material-issue.md). Physical delivery to the client is a later action.

## Administrator configuration

Maintain the receipt-location picker, production and source mappings, permitted completed states, stock-unit checks and receipt automation through the configured property and automation editors. Assign the required stock and record permissions to Warehouse. Keep the receipt conditions aligned with the completion and inspection policy.

Continue with [As-built documentation and final handover](engineering-as-built-handover.md).
