# Work Preparation — Copy planning dates to Material Requirements

A Material Requirement (MR) records the project's material demand and when it is needed. Its **When Required** date can be copied from the project position's calculated **Need By** date when the requirement is raised.

## Prepare and raise the requirements

1. Review the project position's Supply Method, Required By Task, quantity and unit.
2. [Recalculate the project plan](engineering-milestone-planning.md) and review its Procurement view.
3. Check the calculated Need By date.
4. Follow the configured purchasing-release transition.
5. Open **Purchasing → Pending Material Requirements (MR)** and check the source position, item version, quantity, unit and When Required date.

If planning information is missing, complete it before retrying release. The date field must be valid for the selected MR category.

## Demand and stock coverage

**Full** demand mode records the complete BOM requirement, including material already in stock. When automatic reservation is enabled, compatible free stock is allocated to that requirement and only the remaining shortage needs purchasing.

**Shortage** mode records purchasing demand using the configured shortage process. The administrator chooses which policy applies.

Stock allocation respects the pinned item version, unit, physical location and other reservations. Review [opening-stock identification](engineering-production-readiness.md#opening-stock-and-pinned-item-versions) when the stock's revision is uncertain. After a purchase receipt, **Reserve from Stock** can allocate remaining unreserved demand for production.

## Parts inside an assembly with a quantity

The quantity of a part is per one of the assembly it is in. MatStream multiplies it by the quantities above it: a name plate with quantity 1 inside a holding tank with quantity 6 is needed 6 times. Planning and new material requirements use that total. Do not type the total on the part itself, or it is multiplied again.

The **Total Required Quantity** column shows the total for parts where it differs from their own quantity. Requirements that already exist are not changed.

<!-- AI: Total = the row's quantity times the quantity of every assembly row above it up to the project. Requirement and order lines already hold totals and are not multiplied. Production orders still take the row's own quantity. -->

## What happens on a retry or date change?

An existing open MR is reused. A blank date can be filled from the current plan; an existing date is preserved, including a buyer's deliberate change. Saved quantities and purchasing commitments are also preserved.

In Full mode, a mismatch between the saved MR quantity and the BOM quantity requires an explicit review and amendment. Repeating release does not resize historical requirements or their orders. Simply recalculating the plan does not overwrite the MR's saved date.

A late supplier promise belongs to the PO line and affects the achievable forecast. The required date continues to describe the project's need.

## Configure the automation

Open **Configuration → Automations → BOM: Create Material Requirement** and review:

| Setting | Purpose |
|---|---|
| MRCategoryId | Category used for the requirement |
| WhenRequiredPropertyId | Date field receiving the calculated Need By date |
| DemandMode | Full requirement or purchasing-shortage policy |
| ReserveAvailableStock | Whether compatible free stock is reserved when Full demand is created |

Review the equivalent purchasing-route settings if **BOM: Route Released Item** is used. Configure the release transition's required planning fields, permissions and criteria through **Lifecycle Definitions**. Existing requirements need an explicit review when the policy changes.
