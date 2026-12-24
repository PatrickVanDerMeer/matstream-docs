# Engineering — Share an issued document package

An external document link gives named recipients access to a fixed issued package. The package retains its selected file versions even when the working documents later change.

## Prepare the package

1. Check that the Transmittal is issued and that its saved issue lines capture the intended document versions.
2. [Check the PDF before issuing](engineering-transmittal-pdf.md#check-the-pdf-before-issuing), including the covering PDF and actual drawing files.
3. Confirm that the documents meet the workspace's allowed categories and states for sharing.

## Create the link

1. Choose **Actions → Share** on the issued Transmittal.
2. Review the named email recipients, including any supplied by its distribution channel.
3. Choose the permitted external group under **Share as** and review expiry and download options.
4. Enable review when you need document responses or a package acknowledgement.
5. Choose whether to send invitation emails, then **Create link**. Copy the link when it is needed for the agreed delivery route.

Recipients sign in with their named email identity. The portal shows the captured files and permitted properties. Editing a working drawing later does not replace a file in that shared package.

## Manage access and later issues

Use **Manage Access** to add recipients to the same fixed package or to expire or revoke access. A revised document package needs a new reviewed issue and a new share. Creating the replacement does not automatically withdraw an earlier link.

For responses, see [Review an issued package](engineering-transmittal-review.md).

## Administrator configuration

In **Configuration → System Settings**, use the **Document package portal** settings to configure eligible package categories and states, issue-line mappings, allowed document categories and visible properties, external group, expiry and download policy.

The external group's normal permissions still apply. Shared source files remain fixed and read-only. Configure review separately when recipients should submit decisions or marked-up files. An older share without a captured package needs a newly reviewed share; it must not fall back to changing live documents.
