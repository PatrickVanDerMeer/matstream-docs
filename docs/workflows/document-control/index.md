# Document Control Workflow

Follow one document from a project through a Customer Distribution Channel, a transmittal, a commented return and a second issue. Use this guide as a step-by-step acceptance test in a new workspace.

**Stop at every Review checkpoint.** Inspect the result before saving, applying a state change or continuing to the next step. This guide describes expected behavior; it does not record a completed test run.

## Before you start

1. In **MatStream Manage**, create a workspace, for example **Document Control Test**.
2. In Setup, select **Document Control Configuration** and **Document Control Sample Project**, then apply the selection and wait for setup to finish.
3. Open the new workspace in MatStream and confirm its name before changing records.
4. Use an account with permission to create project documents, edit channels, change document/transmittal states and record returns. Use a workspace administrator for configuration checks.

Setup supplies controlled project documents, Distribution Channel draft transmittals and incoming submittal examples. The outgoing examples use the application's normal membership and draft-creation flow and remain Draft for review. For this test use the **Distribution Channel** process below; review the transmittal's assigned lifecycle before transmitting. Retained packages from an older setup are separate examples.

If the seeded sample already supplies a suitable channel or company, reuse it. Keep this rehearsal's new transmittals separate from seeded historical packages so outstanding-return checks are easy to explain.

**Review:** Confirm setup completed successfully and that Document Control categories, channel settings and the transmittal PDF template are available. Record the workspace name and the actual project name used below.

## Test values

Names and dates are examples. Use the actual project number allocated by the workspace's numbering scheme.

| Field | Example |
|---|---|
| Project | `PRJ-20260001` |
| Project Description | `Document Control workflow test` |
| Distribution Channel | `Customer` |
| Source file | `PRJ-20260001-TEST-001.pdf` |
| Description | `Document Control Test` |
| Customer Doc. Name | `CST-TEST-001` |
| Submission Code | `FA — For Approval` |
| Organisation | `Northwind Manufacturing` |
| Contact | `Emma de Vries — Northwind Manufacturing` |
| Expected Review Cycles | `1` |
| Return Period (Days) | `14` |
| Resubmission Period (Days) | `14` |
| Day Counting Method | `Calendar days` |

For Northwind's selected address, use:

```text
Document Control Department
Waalhaven Zuid 55
3088 HJ Rotterdam
Netherlands
```

## 1. Prepare the project and Customer channel

1. Create a test project, or choose the seeded sample project. Enter a recognizable **Description** that differs from its Name.
2. Under the project, create or open a **Document Control Folder**.
3. Choose **Create Distribution Channel** and name the channel **Customer**. Reuse an existing Customer channel if present.
4. Open the channel's **Settings**. Check the planning values above.
5. Select Northwind from Library for **Transmittal Organisation**. Select an address belonging to Northwind, then a contact belonging to Northwind.
6. Check the copied Address, Phone Number and Email Address, and any CC/BCC recipients. Internal recipient groups identify the internal team when sharing is tested later.

**Review before saving:** Organisation, address and contact selectors show records belonging to the selected company. The address contains the department and all four lines. Separate Department, Fax and Publish Destination fields are absent. Save and close only after review.

## 2. Add a project document

1. Upload a small test PDF to the project, using the source filename above and the configured file occurrence category.
2. Set **Description** to `Document Control Test`.
3. Check that the file category has a revision scheme. Record its current version, revision label and lifecycle state; a version number alone is not a revision.
4. Open the file to confirm the uploaded PDF is readable.

**Review:** The source file is in the project and opens correctly. Record its identity and initial version before adding it to a channel.

## 3. Add the document to Customer

1. Select the Customer channel and choose **Add documents**.
2. Open the filter editor. Confirm **Look in** starts at the project. Review folder selection, categories and property conditions in the shared filter editor.
3. Use quick search to find the test document. The separate category dropdown is not needed; categories belong in the filter.
4. Select only the test document and inspect the selection before choosing **Add documents**.
5. Open the resulting channel membership and open its linked file.

**Review:** The original document stays in its project location. Customer has one membership for it. The linked file opens from the membership, and document properties follow the source's latest version. Channel-specific properties remain separate from source-document properties.

With multiple saved filters, also check that reopening Add documents restores this user's last selected filter. A default filter is optional.

## 4. Set the channel-specific document properties

1. Open the document's properties in Customer.
2. Enter **Customer Doc. Name** `CST-TEST-001`.
3. Set **Forecast Submission Date** to a suitable future date.
4. Select **FA — For Approval** as **Submission Code**. Leave Return Code empty.

**Review before saving:** These values belong to this document's Customer membership. They do not rename the source file or set the purpose for another channel. Save and close after review.

## 5. Prepare a draft transmittal

1. Select the document in Customer, then choose **Create transmittal**.
2. Confirm the grid lists the channel's documents and prechecks the document selected in Explorer. Each row has a selection checkbox.
3. Check the generated transmittal identifier. The item Name includes `.pdf`; **Reference Name** contains the identifier without the extension. The form's **Transmittal** field and the PDF's transmittal number use Reference Name.
4. Confirm Project name, Project Description and PO number are read-only. Project Description must show the project's Description, not its Name.
5. Review the recipient copied from Customer. The copy button beside the channel reloads channel recipient settings when needed.
6. Review Transmittal date, Submitted by, Submitted via, Message, CC and BCC. The Address field should show five rows.
7. Check the document's **Submission Code** is `FA`. There is no transmittal default or per-row override.
8. Select **Channel Transmittal Letter — A4** and preview the PDF.

**Review before saving:** The document selection, recipient and message are correct. Submission Date is blank and reads **Not Submitted Yet** while Draft. Previewing a PDF does not transmit the package. Choose **Save and Close** after review, then reopen the draft.

## 6. Review the PDF and submission preview

1. Reopen the saved draft and choose **Preview PDF**.
2. Check the transmittal number, recipient address/contact, project details, message, document Description, revision and Submission Code. The letter should not contain Fax, Publication folder, Default Submission Code or a Version column.
3. Choose **Preview submission** beside Preview PDF. Wait for the progress information to finish.
4. Inspect the proposed submission date and return deadline. With 14 calendar days, counting starts the next day: a submission on 1 January is due on 15 January.
5. Check any outstanding-return warning. A new test document with no earlier transmissions should have no earlier outstanding submission. If a warning appears, identify the earlier transmittal and its recorded return before continuing.

**Review:** Record the proposed deadline. A preview creates neither a transmission nor a final pinned issue. The saved draft still follows the latest document versions.

## 7. Review lifecycle checks

1. Open **Change State** for the draft and select **Transmitted**, without applying yet.
2. Use **Show Children** to inspect its document. Check the blocked/warning icon and hover for the reason.
3. In **Configuration → Lifecycle Definitions → Channel Transmittal Lifecycle**, inspect **Draft → Transmitted** if necessary. Review Criteria severity and Automations.
4. Confirm the configured transition generates the PDF and performs the channel submission/pinning. Keep **Materialize project BOM position and pin engineering version** disabled for this transition; that option belongs to project BOM preparation.
5. If **All children are Final** or **All linked items are Final** is enabled, inspect the document state that the criterion actually evaluates. Severity is configurable: Error blocks, Warning permits continuation with a warning.
6. Release the document using its configured lifecycle, or select its release in the same batch before the parent's transmission. Review the resulting checks again before applying.

**Review before applying:** No unexplained blocking result remains. A child being released in the same batch is considered in the planned result and processed before its parent. Record which document version will be transmitted. Cancel the dialog if anything is unclear.

## 8. Transmit and verify the issued record

1. After reviewing the checks, apply the transition to **Transmitted**.
2. Open the transmittal and its final attached PDF.
3. Check the read-only **Submission Date** next to Status and verify that the final PDF uses it. Keep it distinct from the editable/prepared Transmittal date.
4. Check each document's actual submission date and return deadline against the preview.
5. Expand the transmittal in Explorer and inspect **Uses**. Open the issued document and record its pinned version/revision.

**Review:** The final PDF is attached directly to the transmittal. Issued document links are pinned at transmission, after the lifecycle checks. The Customer membership continues following the current source, while the transmitted record retains its issued versions.

Generating a PDF and recording a transmission are separate from delivering an email or portal share. If sharing is part of the test, review recipients and internal groups first, share only to designated test recipients, and inspect the existing sharing records in **Collaboration** for who received it and when.

## 9. Record a commented return

1. Open the transmittal's return form and select **Accepted with comments** for the document.
2. Attach a test commented PDF to that document's specific submission.
3. Optionally attach a test return package to the whole transmittal.
4. Enter an upload message explaining what needs review. Before saving, have a reviewer subscribe to the relevant item changes if notification delivery is being tested.

**Review before saving:** The commented PDF belongs to the correct submitted document; the package belongs to the transmittal. Both use the Returned Document process. The issued source files and final letter will be preserved. Save the return only after review.

## 10. Find and process returned documents

1. Expand the transmitted document in Explorer: its commented return should appear beneath that submission. The whole-package return should appear directly beneath the transmittal.
2. Open the channel's **Returns** Filter Folder and check that it finds both returned records.
3. Review the upload message and the subscribed reviewer's notification. Record the actual notification result separately from the upload result.
4. Open or configure **Awaiting review** for the project, filtering Returned Documents by their initial review state.
5. Mark only the commented PDF **Reviewed**. Confirm it leaves Awaiting review while the untouched return package remains there.
6. Open or configure **Reviewed, awaiting application**. Confirm the commented PDF appears.
7. After applying the comments to the test drawing, change the return to **Applied to drawings**. Confirm it leaves that worklist and remains available through Returns/history.

**Review:** Return states are configurable through the Returned Document lifecycle. A Return Code records the client's response; the returned file's lifecycle separately tracks internal review/application. Check the outstanding-return warning against the recorded response, rather than assuming an unreviewed attachment means no client response exists.

## 11. Update and reissue the document

1. Use the permitted edit/revision workflow to upload a visibly different test PDF as a new source version. Use the assigned revision scheme when advancing a revision; do not treat every upload as a new revision.
2. Reopen Customer and confirm its membership shows the latest document properties and opens the updated source file.
3. Reopen the first transmitted record and confirm it still opens the earlier pinned file and retains its final PDF.
4. Review the channel's Submission Code and planning fields, then prepare a second draft with the updated document.
5. Preview its PDF and deadline. Investigate any earlier outstanding response before transmitting again.

**Review before the next transmission:** The second draft follows the new source version. The first transmission, its response and returned files still refer to the first issue. Stop here until the new selection and checks have been reviewed.

## Record the test result

For each step record **Not started**, **Passed** or **Needs attention**, with the actual item name/version, expected result and observed result. Record the tester and test date. Do not mark later steps passed merely because setup installed their configuration.

The first rehearsal ends after internal return processing and reissue preparation. A separate client-user portal upload rehearsal can follow once that flow is ready to test.

## Related help

- [Files and documents](../../entities/files.md)
- [Revisions](../../entities/revisions.md)
- [Lifecycle](../../entities/lifecycle.md)
- [Filter Items and Snapshots](../../features/filter-items.md)
- [Uses and Where Used](../../features/where-used.md)
- [Item-change subscriptions](../../features/subscriptions.md)
- [Collaboration](../../features/collaborate.md)
