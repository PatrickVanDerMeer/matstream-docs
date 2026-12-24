# Work Preparation, Production and Quality — Build and inspect the work

Use the Production Order to organise the work, confirm readiness, record material taken from stock and retain the inspection evidence.

## Prepare the order and check readiness

1. Open the Production Order and select its **Production Planning Activity** and **Production Inspection Plan**. Save the selections.
2. Review **Prerequisites** against the released BOM and the work to be done.
3. For each prerequisite, select either the required **Material Requirement** or the **Preceding Production Order** that supplies a manufactured component.
4. Check quantities, material reservations, required supplier-document acceptance and any holds.
5. Set **Prerequisites Reviewed** only when the list is complete.
6. Read the readiness result and resolve its blockers. Recalculate and publish the project plan when forecasts have changed.
7. Follow the authorised **Change State** route to release the order and start work when appropriate.

The reviewed prerequisite list must cover the operation's needs. Material still on order does not count as available stock. A readiness notification prompts the team to check the order; it does not start production.

## Issue the materials

1. Save any order changes and open **Production material issue** on General.
2. Check the item, pinned revision, required quantity, quantity already issued and quantity remaining.
3. Select the shelf from which the material is actually taken.
4. Enter the quantity physically collected and choose **Issue material**.
5. Check the recorded issue and remaining requirement.

The issue reduces shelf stock and the corresponding reservation. For a manufactured subassembly, complete and receive it first, then issue that received output into its parent assembly.

## Record inspections and complete the work

1. Open **Inspection and Test Records**. Use **Prepare inspection records** if records still need to be created from the selected plan.
2. Enter the approved method and acceptance criteria, actual observations and measured results, inspector and inspection date.
3. Attach the required report directly to the inspection record.
4. Submit it **In Review**. The authorised Quality reviewer records **Accepted** or **Rejected**.
5. When the physical work is finished, set **Production Work Complete** and enter **Production Completed Quantity** on the order.
6. Save and choose **Check production completion**.
7. Resolve any remaining blockers, then use the authorised transition to **Completed**.

Report discrepancies and keep the affected work on hold until they are resolved. Completing the order records finished work; the next step records its arrival into warehouse stock.

Continue with [Receive the finished work](receive-finished-work.md).
