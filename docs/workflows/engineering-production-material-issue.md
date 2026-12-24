# Production — Issue material to an operation

Material issue records the physical goods consumed by a Production Order. It reduces stock and releases the matching reservation quantity, providing a history of what the operation used.

## Review the material requirements

1. Open the Production Order's **General → Production material issue** panel.
2. Review each material prerequisite and its required quantity, unit, pinned item version and reservation.
3. For a preceding operation, check **Preceding Output Required Quantity** and confirm that the output has been completed and received into stock.
4. Confirm that the reviewed prerequisites cover the actual work. Save any changes before issuing.

The list is based on the configured prerequisites. It does not automatically prove that every BOM input is covered.

## Record the physical issue

1. Confirm that the order is in an allowed issue state, normally **Released** or **In Progress**.
2. Select the actual stock location and quantity being handed to Production.
3. Choose **Issue material** and review the result.
4. Check the issued and remaining quantities before any further issue.

MatStream checks stock, reservation, item version, unit and permissions. It deducts the physical quantity and releases the matching reservation. It does not infer a missing item version or perform an unspecified unit conversion.

A replacement already consumed through the non-conformance collection process must not be issued again. A preceding operation's output must be received before it can be consumed by the next operation.

## Review history and corrections

Use the material-issue history and stock ledger to follow each posting. If the physical issue was wrong, use the authorised return or correction process rather than editing descriptive fields to imply that the posting was reversed.

## Administrator configuration

Maintain prerequisite mappings, quantities, units, permitted order states, stock-location pickers and issue actions through the configured fields, automations and lifecycle settings. Assign stock, reservation and record permissions to the responsible roles.

See [Check production readiness](engineering-production-readiness.md#opening-stock-and-pinned-item-versions) and [Receive completed goods](engineering-production-receipt.md).
