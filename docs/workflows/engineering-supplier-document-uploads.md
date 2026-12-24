# Supplier — Upload required documents and notify reviewers

Upload supplier evidence to the required-document rows on the purchase-order line. These rows carry the [project's agreed RVD checklist](engineering-project-rvd-requirements.md).

## Upload and review

1. Open the supplier's PO portal share and find the required document beneath the correct line.
2. Upload the evidence file to that requirement.
3. Check that the upload completes and the document moves to its configured submission state.
4. Quality opens the file and reviews it against the requirement.
5. Use the permitted lifecycle transitions to accept it, reject it or request a correction.

A changed file returns to the configured submission state and needs review again. An identical stored file does not create another upload event. Lifecycle permissions control whether a supplier can replace accepted evidence; an authorised reviewer may need to reopen it first.

## Subscribe Quality or other reviewers

Open the RVD or its owning PO line and choose **Subscribe**. Select **State changes / RVD uploads**, the permitted recipients and the desired delivery channels.

Document subscribers can follow that requirement. PO-line subscribers can receive its child RVD upload messages when owner notifications are enabled. Notifications respect access, expiry, own-change choices and other subscription settings. Background processing can combine changes before delivery.

Uploading a document requests review. Acceptance, technical completion and payment decisions follow their own workflow steps.

## Configure the upload state

A workspace administrator opens **Configuration → System Settings → RVD uploads…**.

1. Select the RVD occurrence category.
2. Select the lifecycle state used when evidence arrives. It must belong to a lifecycle assigned to that category.
3. Configure **Notify document subscribers** and **Notify owning occurrence subscribers**.
4. Save the mappings and notification choices.

Mappings identify the actual state, so renaming it preserves the upload route. If a category uses more than one applicable lifecycle, configure each required mapping. A missing or invalid mapping prevents a changed-file upload until configuration is corrected.

Continue with [Check PO-line documentation status](engineering-po-documentation-status.md).
