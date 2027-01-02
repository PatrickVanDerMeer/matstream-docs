# Engineering — Generate and issue the transmittal PDF

For the current channel-based Document Control setup, follow the [complete workflow](document-control/index.md). This page describes an additional configurable engineering workflow; its tab names, preparation states and explicit PDF-generation actions may differ from the standard walkthrough.

The covering PDF records the Transmittal's saved details and selected document versions. Generate it after preparing the issue register, then inspect it before issuing the package.

## Prepare and generate the PDF

1. Save the Transmittal's project, issue purpose and distribution channel.
2. Review **Document Issue Lines**. Open the selected files and confirm the captured versions are correct.
3. Choose **Document Issue Lines → Transmittal → Generate transmittal PDF**.
4. Open the attached PDF on the Transmittal. Earlier generated files remain in History.

Generation creates the covering PDF. Issuing the Transmittal and sharing it are separate actions.

## Check the PDF before issuing

Check the project, recipient, purpose, document list and revisions against the saved Transmittal. Confirm that the actual drawing files have the intended content.

If you change the header, selected documents, captured versions, mapped channel details or template, generate the PDF again. A previously generated or manually replaced file may no longer represent the saved issue.

When the package is complete, move it through **Ready to Issue** to **Issued**, following the configured lifecycle. Then [share the fixed package](engineering-transmittal-portal.md) or [distribute it to workspace recipients](engineering-distribution-channels.md).

## Administrator configuration

Open **Configuration → Automations → Generate Transmittal PDF**. Its **Pdf** settings control allowed categories and states, the template, filename, history comment, issue-line category and whether saved issue lines are required.

Maintain the template, category assignments and field mappings in **Print Templates**. The Transmittal category must permit a file directly on the record. Configure the tab ribbon action to run the automation on the opened Transmittal. Users need access to the issue lines and selected documents.

For recipient details, see [Map the channel details onto the covering PDF](engineering-distribution-channels.md#administrator-map-the-channel-details-onto-the-covering-pdf).

### Configure the blocking issue criterion

In **Configuration → Lifecycle Definitions**, edit the outgoing Transmittal lifecycle. Open the transition to **Issued**, then **Criteria**, and enable **Generated PDF matches saved contents**.

Set its severity to **Error** to prevent issuance when the PDF does not match the saved contents. **Warning** permits the transition. The administrator can edit the failure message; leaving it empty uses MatStream's detailed reason.
