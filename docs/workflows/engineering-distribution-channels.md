# Engineering — Send documents through distribution channels

For the current Document Control setup, start with [Choose who receives the documents](document-control/distribution-channels.md) and [Share the transmittal](document-control/share-and-review.md). The additional internal-distribution and covering-template options below depend on your workspace configuration.

A **Distribution Channel** holds a recipient's organisation, contact details, email addresses and internal workspace groups. Selecting a channel supplies the recipient details for the covering PDF and the distribution preview.

## Maintain the recipient

1. Open the project's Distribution Channels and create or edit the required channel.
2. Enter the organisation, department, contact, delivery address and phone as applicable.
3. Select email contacts for external recipients, workspace groups for internal recipients, or both.
4. Save the channel. The project team can maintain it where their permissions allow.

## Prepare the transmittal

1. On the draft Transmittal's **General** tab, select **Distribution Channel Reference** and save.
2. Select the documents and check their captured versions.
3. Generate the covering PDF and inspect its recipient details.
4. Issue the Transmittal through its configured lifecycle.

Changing channel details after generating the cover requires regenerating it before issue or distribution. Selecting a channel does not send anything.

## Send to a client

1. On the issued Transmittal, choose **Manage → Share**.
2. Review **Send to — responsible reviewer**, CC and BCC. The responsible reviewer can return documents; CC and BCC have view/download access within the share permissions.
3. Review the external permission group, expiry, download and review options. Choose whether to notify any internal groups on the channel.
4. Choose **Create link**. Use the invitation-email checkbox when invitations should be sent.

If contact details or group membership change while the dialog is open, reopen it and review the recipients again. The channel supplies recipients; the configured external permission group controls their access.

## Send to workspace recipients

For an internal channel without external emails, **Share** offers **Send to workspace recipients**. Review the resolved names and confirm. MatStream records the distribution and sends in-app notifications.

These recipients need existing read access to the Transmittal and its documents. Internal distribution grants no additional access and creates no external portal link. Disabled users and expired memberships are excluded.

## See what was sent

Open **Distribution Records** on the Transmittal. Each record retains the actual recipients, channel and contact details, selected document versions, sender, time and external share where applicable. **Distribution Details** explains the captured package; **Issued Versions** opens the captured Transmittal version.

Later channel edits affect future distributions. Earlier distribution records and fixed portal packages retain their original contents.

## Administrator configuration

Under **Configuration → System Settings → Distribution channels**, maintain eligible channel categories and states, the channel reference, email and group mappings, contact details, distribution-record mappings and notification wording. Maintain record permissions and group membership through the usual category and workspace administration.

### Administrator: map the channel details onto the covering PDF

1. In **System Settings → Distribution channels**, maintain **Contact and address details to display and retain**.
2. In **Print Templates**, open the Transmittal template's **Header Data**.
3. Map each required field to its source under **Distribution channel**, such as contact person or delivery address.
4. Place the corresponding markers in the Word template, upload it and save the mappings.
5. Generate a draft PDF and review the layout and values.

Use the existing marker more than once in Word if the same source must appear in several places. Users generating the PDF need read access to the mapped channel and contact details.

See [Reissue through Distribution Channels](engineering-reissue-drawings.md#reissue-through-distribution-channels).
