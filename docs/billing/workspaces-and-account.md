# Workspaces and your account

## Create a workspace

Open **Manage > Workspaces**, select the company, then choose **New workspace**. If you have no company, enter a company name before creating your first workspace.

The company Owner can create workspaces. Company Admins can create them while the company setting permits it. Free permits one active workspace; paid plans permit unlimited workspaces. The server enforces the limit even if an old screen still offers the action.

Each workspace has its own members and groups. The creator becomes workspace Owner and receives Editor access if they already hold a company seat or one is available; otherwise they become a Viewer. No other company user is automatically added.

On Free, workspace names and slugs are locked after creation. Paid company plans unlock them. Changing a slug breaks existing workspace links.

## Company Owners and workspace access

A company Owner can see the company's workspace list, archive a workspace, or assign another active workspace member as its Owner. A company role alone does not grant access to workspace data. Workspace administration continues to use workspace roles.

## Transfer workspace ownership

A workspace Owner or company Owner can transfer an active workspace to an existing active member. The outgoing workspace Owner becomes an Admin. The recipient keeps their current Editor or Viewer access.

Company billing does not change: the subscription, invoices, payment mandate and billing date stay with the company. This does not move the workspace to a different company.

## Archive a workspace

Use the workspace card's delete action and confirm its slug. The workspace is archived, starts its retention period and stops counting towards active workspace and seat usage. Its public URL slug is released immediately and can be used for a new workspace. The retained workspace keeps its identity, data and links under a unique internal slug until it is purged; reusing the URL does not copy its data or access permissions. Export anything needed before deletion; see [Backup and restore](../admin/backup-restore.md).

Archiving a workspace never cancels the company subscription. Other workspaces and their billing continue. Manage company cancellation separately on **Companies**.

## Delete your account

Open **Account**. Closure is blocked while you own an active workspace or a company with workspaces, billing history or a paid plan. Transfer the relevant ownership first. Archived workspaces and retained company invoices also require a company Owner.

An unused Free company without workspaces or invoice history can be removed with the account. Other company and workspace memberships are removed. Existing workspace data and its history remain in the workspace.

## Free-company limit

A person may create or acquire at most one Free company, and cannot voluntarily downgrade another company to Free while already owning one. Automatic downgrade after non-payment is an exception; it does not delete data or prevent existing editors from working. Further growth is limited by each company's resulting plan.
