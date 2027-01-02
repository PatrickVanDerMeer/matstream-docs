# Project team — Review comments and reissue

Process the client's response through its lifecycle and the Owner's follow-up task. Read the actual comments before changing the drawing.

## Start the next document revision

1. Open the review from the task's **Related item** and read **Comments** and **Attached File**.
2. Use **Change State** to move the review through the handling states configured in your workspace.
3. Open the source in **Engineering Documents**, then **Actions → Change State**.
4. Select the linked definition and File Occurrence and choose **Work in Progress** for both released rows.
5. Review the selections, choose **Apply** and check both results.
6. Reopen the document and check its next revision, for example B after A.

The standard controlled-document transition from **Released** to **Work in Progress** advances the revision automatically. Do not also use **Change Revision** for the same change: first check what the transition already did. An administrator-customised lifecycle can differ.

Changing only a membership's forecast date does not start a document revision. A resubmission addressing remarks needs an updated working document.

<!-- AI: The seeded Controlled Document lifecycle uses bump_revision on Released -> Work in Progress. Verify the definition revision and occurrence's resolved revision without manually advancing again or creating duplicate revisions. Shared Change State must honor child/parent dependencies, inherited properties and pins. State changes alone do not modify PDF content. -->

## Correct and release the document

1. Correct it in its authoring application. For a Document Index, correct Client memberships' **Submission Code** and **Forecast Submission Date**.
2. Replace the PDF on the same Library document, or [regenerate the index through its linked template](document-index.md#generate-and-inspect-the-pdf).
3. Open the PDF and check its contents and MatStream revision.
4. [Release the definition and File Occurrence](release-documents.md) after the checks pass.
5. Complete the review's handling state and follow-up task when the work they require is finished.

Use the review lifecycle and task for progress. This walkthrough does not require the older **Engineering resolution** fields.

## Send the new issue

1. Check the Client membership's next Submission Code and forecast date.
2. Create a **new transmittal** with the revised document.
3. Transmit and share it through the same checks as the first issue.
4. Check the new actual submission date, deadline and expected review.
5. Open the earlier transmittal, review and portal link. They must still show the original issued PDF and client return.

Do not erase old submission dates to make planning look empty. The next transmission records its own dates and deadline, and creates a new review when a return is required. The earlier task still refers to the earlier review.

<!-- AI: Previous shares stay active until separately expired/revoked. Do not automatically revoke them, reuse a prior submission's review for a new issue, clear history, or assume a forecast edit authorizes retransmission of unchanged released content. Task/project/budget references govern booked-hour rollups; do not add structural duplicate ownership. -->

Return to the [complete workflow](index.md), or continue with [Vendor Documents](vendor-documents/index.md).
