# Editor seats

A company purchases editor seat capacity. Each seat belongs to one signed-in user. The same user editing in several active workspaces of that company consumes one seat; two users consume two seats. Companies have separate subscriptions and seat counts.

## Workspace access stays separate

Every workspace maintains its own members and groups. Assign **Editor** or **Viewer** once per person for the company. That assignment applies in every workspace they can access, including workspaces they join later. It does not add workspace memberships, enable disabled users or bypass group permissions. Viewer access is free.

Adding a person's first workspace membership or accepting their first invitation can assign an available Editor seat. If capacity is full, the person starts as a Viewer. An existing company assignment is preserved when a workspace membership is added, enabled or synchronized: an explicitly assigned Viewer stays Viewer, and an Editor uses the same seat in additional workspaces.

## Assign seats

Only the company Owner can explicitly change Editor/Viewer assignments or purchase capacity.

1. Select the company in the Manage header.
2. Open **Company Editor Seats** in the sidebar. Each person appears once.
3. Choose **Editor** or **Viewer**. The assignment is saved immediately for the whole company.

The workspace **Workspace Members** panel shows the inherited company assignment without a separate Editor/Viewer selector. Management roles and workspace access remain separately controlled.

Group permissions and workspace membership are managed separately; see [Users & groups](users-groups.md).

## Release a seat

Change the person to **Viewer** in **Company Editor Seats** to release their seat across the company. Removing or disabling workspace access, or archiving a workspace, leaves the company assignment reserved until it is explicitly changed. A company administrator can also assign an Editor seat before the person receives workspace access; that allocation counts as one seat.

After release, the capacity can be assigned to another user. A single seat cannot simultaneously cover two distinct users.

## Buy capacity

Use **Companies > Plan and purchased seats**, calculate the price and complete payment. An unpaid quotation does not unlock additional seats. See [Changing a plan](../billing/upgrading.md).

## Over capacity

After automatic downgrade, existing company Editors keep their assignment. New Editors are refused until capacity is available. Someone changed to Viewer while over capacity cannot take a seat back until there is room.

Seat changes are saved immediately. Tenant caches are invalidated on a best-effort basis; allow up to five minutes for a workspace's cached seat to expire if invalidation cannot reach its server.
