# Document Control — Choose who receives the documents

A **Distribution Channel** holds a recipient's document list and submission planning. The same project document can belong to Client and an internal channel without becoming two working documents.

## Check the channel

1. Open **Document Control Folder** and select **Client**, or create the required channel.
2. Open **Settings** on the **Distribution Channel** ribbon.
3. Check the recipient organisation, contact, address and email details.
4. Check the return period, resubmission period and day-counting method, then save.

The return period determines the expected response deadline. A forecast date plans a submission; it does not transmit a document.

## Add a document from Engineering Documents

1. Open the project's File Occurrence.
2. Select **Distribution Channels**, then **Add to Distribution Channel**.
3. Choose the channel belonging to the intended project, for example **P00001 - Sample Project — Client**.
4. Choose **Add to Distribution Channel** and check the membership row.

An existing membership is reused. You can also select a channel and use **Add documents** for several project documents. A reserved document can join the channel before its file is ready.

## Plan the submission

1. Open the document's channel membership on **General**.
2. Set **Forecast Submission Date** to the planned date.
3. Select **Submission Code**, for example **FR — For Review**.
4. Choose **Save & Close**.

Set these on the membership for this recipient. Another channel can have different planning for the same document.

**Actual Submission Date** and **Return Deadline** describe a recorded submission. Editing the forecast does not clear or rewrite that earlier submission. Do not delete the recorded dates just to plan a new issue.

<!-- AI: Document Channel Membership is a separate occurrence retaining source traceability. The current register may describe the last submission while forecast/code plan the next issue. Issued transmittals and review context preserve exact submission evidence. Do not clear historical dates through SQL when a new forecast is entered. -->

Continue with [Create the Document Index List](document-index.md).
