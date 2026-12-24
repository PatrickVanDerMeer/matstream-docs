# Sales — Quotation and project

Record the customer agreement in a quotation, then use its acceptance to start a traceable engineering project.

## Review the quotation

1. Open the quotation in **Explorer → Sales → Quotations**.
2. Check the client, customer contact, scope, quantities, prices and currency.
3. Review delivery terms, payment terms, validity and exclusions with the responsible people.
4. Open the quotation PDF and check the information the customer will receive.
5. Follow the quotation's review process, change it to **Issued** and send it through the agreed delivery process.

To create an opportunity, use the folder tree's **…** menu. See [Opportunities and quotations](../features/opportunities-quotations.md).

## Record acceptance and open the project

1. Retain the customer's order or written acceptance.
2. Open **Change State** and select the configured acceptance transition.
3. Read any blocking message. Use **Show Children** when quotation lines still need approval.
4. Apply the transition after the required reviews are complete.
5. Refresh Explorer and open the project in the configured project folder.
6. Check the copied client, contact and commercial details, then complete the project title, manager, scope and schedule.

The project links to the exact accepted quotation version. Copied information is a snapshot: later quotation edits do not continuously update the project. If project creation reports an error, resolve it before retrying and check whether a project already exists.

## Administrator configuration

Open **Configuration → Automations → Create Project from Quotation**. Review the target project category, destination folder, naming and field mappings.

Each mapping selects a quotation field, a project field, an optional default and whether the value is required. **Default only** always uses the configured default; other defaults fill an empty source. A missing required value prevents project creation.

Attach the automation to the appropriate acceptance transition under **Lifecycle Definitions**, with suitable permissions and criteria. Target fields must belong to the Project category and accept the supplied values. Match delivery-date mappings to the agreed business meaning of each field.

Continue with [Add the assembly to the project](engineering-add-assembly.md), or return to the [Engineering Project Workflow](engineering-project/index.md).
