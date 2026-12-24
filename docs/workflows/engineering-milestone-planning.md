# Engineering — Plan material needs against a milestone

Plan materials for the activity that needs them, rather than assuming every component is needed on the project's completion date.

## Set the project milestone

1. Open the project details and select **Milestones**.
2. Create or open the milestone that the work depends on.
3. Select **Fixed Milestone Date** when its Due Date is an agreed target.
4. On **Planning**, enter the **Due Date** and save.
5. Keep Planned Start and Due Date consistent when changing an existing milestone.

A fixed milestone keeps the agreed target visible. The achievable forecast can still move later when materials or preceding work are delayed.

## Connect the components

1. Open the relevant project BOM position.
2. Check quantity and unit.
3. Select **Supply Method** and review lead time and handling time.
4. Use **Required By Task** to select the task or milestone that needs the item.
5. Confirm that the selected task belongs to the same project, then save.

These are project planning decisions. Update the project position rather than changing a reusable Library definition for one project's needs.

## Calculate and review

Open the project's **Planning** tab and choose **Recalculate plan**. In **Procurement**, review **Need By** and **Order Before**, taking the configured calendar, lead times and handling times into account.

If a supplier changes a delivery promise, update the relevant purchasing information and recalculate. Review the achievable start, finish and delay against the target, then publish the plan when it is ready for the team.

The material's required date expresses when the work needs it. A later supplier promise affects the forecast; it does not automatically move the agreed need date.

## Administrator configuration

Maintain task and milestone properties, defaults, calendars and planning rules through the existing configuration editors. Configure **Fixed Milestone Date** on the milestone category and select the date and task mappings used by procurement automations.

Continue with [Copy planning dates to Material Requirements](engineering-material-requirement-dates.md).
