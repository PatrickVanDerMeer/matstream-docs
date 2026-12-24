# Production — Collect the replacement and resume work

After a replacement reaches **Ready for Pickup**, record its physical collection, resolve the affected hold and check the operation's readiness before starting or resuming work.

## Record collection

1. Open the non-conformance and check the replacement purchase, accepted inspection, allocation and pickup instructions.
2. Set **Replacement Collection Location** to the actual stock shelf or bin and save.
3. Confirm that the correct goods have been handed over.
4. Choose **Change State → Collected**, record a useful handover comment and apply the change.

With the collection automation enabled, the transition consumes the replacement quantity of the pinned item version from that location and releases the matching reservation quantity. It records the collection against the non-conformance and affected operation.

Missing stock, reservation, required evidence or permission prevents collection. Retrying the same collection does not consume the goods again. Reopening the non-conformance does not reverse a posted issue; use the authorised warehouse correction process if a return is needed.

## Resolve the hold

Open the Production Order's **Prerequisites** and clear **Prerequisite Hold** only after its reason has been resolved. A **Production Hold** on the whole order is a separate decision and must be cleared separately by an authorised user.

Collection covers only the replacement quantity. Other required material and later operations retain their own prerequisites and holds.

## Start or resume the operation

Save the changes and return to **General → Production Readiness**. Use **Refresh readiness** or **Evaluate and publish** and resolve any remaining blockers.

When the saved evidence qualifies and the team is ready to work, an authorised user moves the order from **Released** to **In Progress** through the configured lifecycle. Readiness alone does not start the operation.

## Administrator configuration

Configure the collection-location picker through **Property Definitions** and the collection action through its lifecycle transition and automation. Users need the applicable lifecycle, stock-management, reservation and read permissions. Maintain readiness rules, transition criteria and notification settings through the same configuration used for [Production Readiness](engineering-production-readiness.md).

Continue with [Production completion and inspection records](engineering-production-completion.md).
