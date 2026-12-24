# Project Management and Purchasing — Plan payment milestones

Payment milestones record the agreed installments, conditions and dates for customer invoicing or supplier payment. They make the commercial plan visible alongside the project's delivery and documentation progress.

## Create the plan

1. Open the current **Project** or **Purchase Order**.
2. Under **General → Payment planning**, enter **Payment Schedule Basis**, **Currency** and **Payment Schedule Date**, then save.
3. Open **Payment Milestones**, open the **Payment planning** menu and choose the configured plan-creation action.
4. Review the installments, their conditions and the total planned amount against the agreement.
5. Enter the planned or due dates, responsible people and invoice references.
6. Add supporting documents and save.

The configured schedule determines installment labels, percentages and conditions. Review event-dependent dates rather than assuming every installment is due on the schedule date.

## Invoicing and paying are different

Project milestones track customer invoice progress. PO milestones track supplier payment progress. An invoice being issued does not establish that it has been paid.

Creating a schedule records the agreement. Eligibility, requesting approval, approval, invoicing and payment are separate actions with their own evidence and permissions. Project invoice eligibility requires the responsible person's review.

## Automatic PO payment eligibility

The configured evaluator reads whole-order evidence. Depending on the milestone's rule, it checks order issue, full delivery, required current accepted supplier documents and any **Payment Hold**. One qualifying line does not establish that the whole order qualifies.

Open **General → Payment planning** to read the result. Save edits first, then use **Refresh status** to inspect current evidence or **Recheck eligibility** to apply permitted eligibility transitions.

The evaluator manages its configured eligibility states. Requested, Approved or Paid records retain their history; if their evidence changes, the panel can report **Review required**. The live transition criterion also checks current evidence before a protected transition.

Eligibility does not execute a payment or validate settlement. Review invoices, commercial amendments and payment authority through the agreed financial process.

## Reruns and changes to the agreement

Repeating plan creation preserves existing milestones and deliberate edits or removals. Changing the basis, currency, conditions or installment structure requires a reviewed amendment; it is not an automatic recalculation of an approved agreement.

## Administrator setup

Under **Configuration → Automations**, maintain the plan-creation action, installment mappings, percentages, rule keys, labels and date offsets.

Configure **Purchasing: Evaluate payment milestone eligibility** with the relevant categories, issued states, evidence rules, hold property, managed eligibility states, executor and event/reconciliation settings. Keep the **Payment Eligibility Rule** options aligned with those rules.

Maintain field placement and editability through category properties, and transition permissions and eligibility criteria through **Lifecycle Definitions**. Protect financial fields and assign an executor with the required record and transition access.
