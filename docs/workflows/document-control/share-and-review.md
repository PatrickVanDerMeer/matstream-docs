# Share the transmittal and review it in the portal

Share the transmitted transmittal as one package containing its covering PDF and issued documents.

## Create the share

1. Select the transmittal and choose **Manage → Share**.
2. Enter one address in **Send to — responsible reviewer**. This person can return a review.
3. Add **CC** and **BCC** if needed. They can view and download within the share's permissions, but cannot submit document reviews. Other recipients do not see BCC addresses.
4. Review **Share as**, available access and expiry.
5. Keep **Request review responses** selected when expecting client decisions.
6. Choose whether to **Send email invitations** and enter the message.
7. Review everything before **Create link**. Check the result, then choose **Done**.

Open **Manage → Manage access** to find the share again. Its blue link opens the portal in a new tab; the copy icon copies the link. Creating or revoking a share does not undo the transmittal's recorded transmission.

## Read the issued package

Sign in with the invited email address.

- **Transmittal** shows sender, To and CC recipients, subject, message, submission details and covering PDF.
- **Documents** shows issued documents. Select one to view its PDF and review panel.
- **Download all (.zip)** downloads the covering PDF and permitted documents together. The browser controls the save location; use its save-location prompt or download settings to choose a folder when available.

The transmittal is on its own page. Submit drawing comments through **Documents**, not as a whole-transmittal response.

## Return a document review

1. As the responsible reviewer, select **Documents** and open the intended document.
2. In **Document review**, select **Response state**, for example **Approved with Comments**.
3. Enter **Comments**, upload a marked-up PDF, or provide both as required by the decision. For the standard **Approved with Comments** decision, either comments or a reviewed PDF is sufficient.
4. Drop one PDF in **Drag and drop review PDF here**, or use **Upload file**. Check its filename and the size limit below **Commented PDF**.
5. Choose **Submit review** and wait for confirmation.
6. Check **Submitted responses** and download the returned PDF to verify it if needed.

Each document locks after its return. Further returns require an authorised user to reopen it for correction.

<!-- AI: Enforce named-recipient roles server-side; never expose BCC. Submissions update the expected numbered review, execute configured transition automations and preserve evidence/history. Respect configured CommentsRequired, PdfRequired, CommentsOrPdfRequired and size limits. A retry must not duplicate reviews/tasks. Do not send test invitations to real recipients without explicit authorization. -->

Continue with [Find the returned review and follow-up task](record-returns.md).
