# API keys

A workspace API key lets a trusted integration connect using a **client ID** and **client secret**. The key belongs directly to the workspace where it is created. It cannot be used for another workspace.

Each data operation acts as an explicit **executing user**. MatStream checks that person's account, workspace membership and permissions. The key does not add the creator's or administrator's permissions to that user.

## Create a key

Workspace owners and administrators can create and manage keys:

1. Open **MatStream Manage → Workspaces → API Keys** for the intended workspace.
2. Click **+ New API Key**.
3. Enter a descriptive **Name**, such as *Vault publishing*.
4. Optionally set **Expires**.
5. Click **Create** and copy the **Client ID** and **Client secret** into your password manager or integration's protected credential storage.

There is no **Bound User** field and no **Publish as releasing user** toggle. Supplying an executing user is always required for publishing and workspace-data access. The key's creator is recorded separately for auditing.

!!! warning "The secret is shown only once"
    MatStream stores a hash of the secret and cannot display or recover it later. The Client ID remains visible in the list. If the secret is lost, create a replacement, update and verify your connections, then revoke the old key. Keep secrets out of source control and shared screenshots.

## Connect from MatStreamConnect

Open Connect's **API key login** tab, enter the workspace address, **Client ID** and **Client secret**, and select **Remember me** if the connection must survive a restart. No email is entered on this tab.

Connect checks the key and its workspace routing without creating a user session or obtaining a bearer token. When a Vault job publishes, it sends the MatStream user identity captured from Connect User login on the submitting/releasing computer as the executing user. That user must have an active, verified MatStream account with an active Editor membership and the permissions required for the operation. Free-plan Editors are supported; a paid subscription is not an extra publishing requirement.

Use **User login** for interactive file opening, check-out and check-in. See [MatStreamConnect](../integrations/matstream-connect.md#setup-window) for both tabs and saved-credential behavior.

Treat a key as a trusted integration credential: its holder can request operations as eligible users in its workspace. Capture the real initiating user in your integration; do not substitute an editable drawing author or the Job Processor's Vault login.

## Manage keys

The list keeps both active and revoked keys visible. Drag the column-header boundaries to resize columns.

| Key state | Action | Result |
|---|---|---|
| Enabled | **Revoke** | Disables the key. It cannot establish a connection or obtain another token. Workspace requests also revalidate key status, so an earlier token does not preserve access after revocation. |
| Revoked | **Wastebin icon** | Opens a confirmation to **Delete permanently**. Only a revoked key in this workspace can be deleted. Its key record is removed; existing request logs are not deleted. |

Deletion is optional and cannot be undone. Keeping a revoked record preserves its management history without allowing it to authenticate.

## Rotate a key

1. Create a replacement in the same workspace.
2. Update Connect or the integration with its new Client ID and secret.
3. Verify the connection and an authorized operation.
4. Revoke the old key. Delete its revoked record later if your administrator wants to.

Existing keys retain their credentials, workspace, enabled status and expiry when the workspace-key feature is installed. They no longer depend on a bound account or the old publishing toggle.

## Related

- [API authentication](../dev/authentication.md) — connection validation and per-user access tokens.
- [First API request](../dev/first-request.md) — a read-only PowerShell example.
- [Users and groups](users-groups.md) — workspace access and permissions.
- [MatStreamConnect](../integrations/matstream-connect.md) — desktop and Job Processor configuration.
