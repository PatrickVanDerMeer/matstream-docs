# Editor seats

A company purchases editor seat capacity. Each seat belongs to one signed-in user. The same user editing in several active workspaces of that company consumes one seat; two users consume two seats. Companies have separate subscriptions and seat counts.

## Workspace access stays separate

Every workspace maintains its own members and groups. A company seat allows editing only in workspaces where that person is already an active member with Editor access. It does not add them to other workspaces or bypass group permissions. Viewer access is free.

Adding or enabling a workspace member, accepting an invitation, or synchronizing a member's email can automatically assign an available paid seat. If capacity is full, a new distinct editor remains a Viewer. An existing company editor can receive Editor access in another workspace without using an additional seat.

## Assign seats

Only the company Owner can explicitly change Editor/Viewer assignments or purchase capacity.

1. Open **Manage > Companies** and select the company.
2. Use **Seat assignments** to see each user's active workspace memberships.
3. Choose **Editor** or **Viewer** for a membership. The company count updates after saving.

A company Owner who is also a workspace administrator can change these assignments in the workspace's **User Licenses** panel. That panel shows both editors in the workspace and company-wide seat use.

Group permissions and workspace membership are managed separately; see [Users & groups](users-groups.md).

## Release a seat

A user releases their company seat only when they no longer have Editor access in any active workspace of the company. Remove, disable or change their access to Viewer in every applicable workspace. Archiving a workspace removes its memberships from the company usage count.

After release, the capacity can be assigned to another user. A single seat cannot simultaneously cover two distinct users.

## Buy capacity

Use **Companies > Plan and purchased seats**, calculate the price and complete payment. An unpaid quotation does not unlock additional seats. See [Changing a plan](../billing/upgrading.md).

## Over capacity

After automatic downgrade, existing editors keep editing and can be Editors in additional company workspaces without adding another distinct person. New editors are refused until capacity is available. Someone who releases their last Editor membership while over capacity cannot take a seat back until there is room.

Seat changes are saved immediately. Tenant caches are invalidated on a best-effort basis; allow up to five minutes for a workspace's cached seat to expire if invalidation cannot reach its server.
