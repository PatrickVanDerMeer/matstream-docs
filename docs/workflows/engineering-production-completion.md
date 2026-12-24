# Production — Complete work and record inspections

Production completion records the finished quantity and confirms that the operation's required inspections and prerequisites qualify. Finished-goods receipt and material issue are separate stock actions.

## Prepare the inspection records

1. Select the appropriate **Production Inspection Plan** on the Production Order and save.
2. In **Production Completion**, choose **Prepare inspection records**. The configured release transition can run the same preparation.
3. Open **Inspection and Test Records** and review the records required by the selected plan.

Where configured, a missing saved inspection plan blocks release. Confirm that the plan matches the work and that its review requirements have been completed.

## Record the actual results

1. Complete **Inspection Method and Criteria** with the approved procedure, drawing revision and acceptance criteria.
2. Enter actual observations and measurements in **Inspection Results**, including exceptions and their disposition.
3. Select **Inspected By** and enter **Inspection Date**.
4. Attach the required report directly through **Attached File** and save. A related document elsewhere does not satisfy a direct-attachment requirement.
5. Use **Change State** to submit the record **In Review**. An authorised Quality user chooses **Accepted** or **Rejected**.

A prepared record is an instruction to perform an inspection, not proof that the inspection passed. Resolve rejected results through the quality process.

## Complete the production order

1. When work is finished, set **Production Work Complete**.
2. Enter the actual **Production Completed Quantity** and save.
3. Choose **Check production completion**.
4. Resolve the displayed blockers, including inspections, quantity, plan review, active holds and operation prerequisites.
5. When the check passes, an authorised user moves **In Progress → Completed**.

Each operation, including final assembly, needs its own appropriate evidence. Completion does not receive output into stock or issue all input material. If accepted evidence is later withdrawn, review the new blocker and use the configured correction process; an already completed order does not automatically reopen.

## Administrator configuration

Maintain plan choices, fields, file requirements, defaults and permissions through **Categories** and **Property Definitions**. Use **Display Tabs** for the inspection register and **Automations** for inspection preparation and completion rules. Configure release and completion criteria in **Lifecycle Definitions**, including who can accept or reject results.

Continue with [Production material issue](engineering-production-material-issue.md) and [Finished-goods receipt](engineering-production-receipt.md).
