# Category editor dialog

The category editor dialog is the main interface for creating and
editing categories in MatStream. It uses a deferred save model —
all changes are held in memory and only written to the database
when you click **Save** or **Save and Close**.

---

## Opening the dialog

The dialog opens from **Configuration → Categories**:

- Click **New** to create a new category
- Select an existing category and click **Edit** to edit it
- Double-click a category row to edit it

The yellow **?** beside the close button opens this category-editor help page in a new tab,
so you can read it while keeping the category dialog open.

---

## General tab

The top section of the dialog contains the category's core settings:

| Field | Description |
|---|---|
| **Name** | Required. The display name of the category. Must be unique in the workspace — MatStream matches categories by name, so two categories cannot share one. Maximum 100 characters. |
| **Description** | Optional. A description of the category's purpose. Maximum 255 characters. |
| **Category purpose** | A built-in starting point that selects the business role and behavior together. Only presets compatible with the category family are offered. Existing combinations are matched without changing any stored settings; unmatched combinations appear as **Custom (existing settings)** and are preserved until a built-in purpose is explicitly selected. |
| **Numbering scheme** | The template used to generate unique entity numbers. |
| **Revision scheme** | The sequence used for formal revision labels. |
| **Version creation policy** | When editing an entity creates a new version rather than updating the current one. |
| **Is a file** | Whether entities of this category can hold a file directly. Choose **Allow file attachment** or **No file attachment**. Shown only for Definition and Occurrence categories; Folder categories never hold a file. When attachment is allowed, the entity dialog gets an **Attached File** tab with the upload and a **Placeholder** checkbox (see [File placeholder](../entities/files.md#file-placeholder)). The Photo behavior sets this automatically. |
| **Show in New dialog** | When unticked, the category is hidden from the New dialog, Change Category, document upload and data import. It remains fully editable here. Use it for heading categories and for anything whose entities must only be created by a process. |
| **Suppress children in Explorer** | Stops the Explorer expanding this category's entities into sub-items. |
| **Visible in Library search** | Includes the category in Library search and its category filter. Permissions still apply. |
| **Occurrence scope in Library search** | All occurrences, Library-owned occurrences, or Explorer-owned occurrences. Available for occurrence categories. |
| **Name guidance** | Guidance displayed when entering a new entity's name. |
| **Suggested names** | One suggested name per line. Users can choose a suggestion or enter their own name; numbering schemes take precedence. |

In General, **Icon Preview** comes first, followed by **Category purpose** and
**Description**. **Name guidance** and **Empty view guidance** are at the bottom,
after **Visible in Library search**. Each shows a preview of the current text.
Click its gear icon, aligned with the checkbox column, to edit the text in a dialog. **Apply** updates the category's
unsaved settings; **Cancel** or the close button discards the text edit. Empty view
guidance supports line breaks and up to 2,000 characters. Clear the text to remove
custom guidance.

Changes mark the category as dirty. Use the category's **Save** or **Save and Close**
button to store them, or **Cancel** to discard all pending category changes.

!!! note "Lifecycles are on their own tab"
    A category can carry more than one lifecycle, with one marked as the 
    default that new entities start in. Use the **Lifecycles** tab rather 
    than the General tab to assign them.

!!! warning "Changing the behaviour of a category in use"
    Behaviour determines which derived properties an entity has and how the 
    platform treats it. Changing it on a category that already has entities 
    can leave existing rows without the data the new behaviour expects — for 
    example, switching a line category from Stock Line to Material 
    Requirement leaves old lines with ledger entries but no stored quantity. 
    Decide the behaviour before creating entities where you can.

---

## Category purpose presets

Category purposes are built-in starting points selected in the category editor. Each purpose sets
Business role and Behavior type together and supply defaults for Version creation policy,
File attachment and Suppress children. These starting points are defined by MatStream; there is
no separate workspace preset editor.

Use the **i** icon beside Category purpose to read the purpose's guidance and any preset defaults.

Every purpose uses **Daily or editor change** for version creation. Document, Photo, Part,
Assembly, Equipment and Weld Assembly allow file attachment. Other purposes disable direct
attachment, except Required Vendor Document: its occurrence allows an uploaded vendor file,
while its Library definition has no direct attachment.

Document, Photo, order/quotation lines, material requirements, Stock Line, Timesheet Line,
Required Vendor Document, Hour Rate, SupplySource, HourType and TimeBalance suppress children
in Explorer. Other purposes leave child expansion available. Document supports both Library
definitions and Explorer occurrences, and retains its identity when its name or settings change.


Administrators can adjust the resulting values independently for each category. Use General for
version creation policy, file attachment and Suppress children. Business role and Behavior type are
selected together through Category purpose. The category name and description remain independently editable.

Changing Category purpose automatically applies that purpose's defaults to the unsaved category.
Adjust the values in General before saving, or click Cancel to discard the changes.
A default that is not specified keeps the category's current value. Opening an existing category
never applies defaults, so existing customizations are preserved. Other category settings, including
icons, lifecycles, numbering and revision schemes, remain unchanged.

Manage uses the same purpose defaults when creating categories. Rerunning setup preserves
existing category overrides. Existing server validation and permissions continue to apply.

## Properties tab

The Properties tab shows the properties assigned to this category.
It is split into two panes:

- **Left pane** — the assigned properties grid
- **Right pane** — two tabs for the selected property: **Permissions** and **Automations**

### Assigned properties grid

Each row represents one property assignment. Columns:

| Column | Editable | Description |
|---|---|---|
| Property | No | The name of the property definition |
| Group | Yes | Optional group heading shown on the entity form |
| Required | Yes | Whether the field is mandatory |
| Default Value | Yes | Pre-filled value for new entities |

Toggle **Enabled** directly in the row. Changes use the category editor save flow. There is no pencil button or separate sort-order/enable dialog, and double-clicking a row does not open one.

Rows can be dragged to change sort order. The sort order determines
the sequence in which properties appear on the entity detail page.

### Property automations

The **Automations** tab on the right lists the automations that can run when the selected property
changes. Tick **On** to attach one; the gear next to its name opens its settings. Automations attach
to a *saved* property assignment, so save the category first when you have just added the property.

An automation runs **the moment the value changes in an editor**, not when the entity is saved. What
it writes appears in the open dialog straight away, can be edited like anything the user typed, and
is discarded by **Cancel**. Nothing is stored until **Save**.

Today there is one: **Copy Property Values**. Put it on a property that holds a reference to another
entity (a Purchase Order's *Vendor* or *Supplier Contact*). Each row of its settings reads a property
of the referenced entity and writes it to a property of the entity being edited:

| Setting | Meaning |
|---|---|
| Source | A property of the referenced entity. **(clear the target)** has no source: the target is emptied. |
| Target | A property of this category. |
| Keep if blank | When the source has no value, leave the target as it is instead of blanking it. |

Both properties must hold the same kind of value (text to text, number to number). References and
thumbnails are never copied, though a reference can be cleared. Properties the user may not edit are
skipped, and the values the source shows follow the usual read permissions and inheritance, so a
contact's address that falls back to its company is copied as the company's address.

When the referenced entity is cleared, rows without **Keep if blank** clear their targets as well.


### Adding properties

Click the **+** button to open the property picker dialog. Select
one or more properties and confirm. The selected properties are added
to the grid immediately as unsaved rows.

### Removing properties

Select a row and click the **×** button. The row is flagged for
removal in memory. The actual deletion happens when you save.

### Property permissions

When you select a property row, the right pane shows which workspace
groups can view and edit that property. Permissions are loaded lazily
from the API the first time you select a property. Changes are held
in memory until you save.

#### How access is decided

A property is either **open** or **restricted**, and which one it is
depends only on whether the pane contains any rows:

| Permission rows | Who can see the property |
|---|---|
| **None** | Everyone who can open the Library |
| **One or more** | Only members of the groups you granted, plus administrators |

A property with no rows is not restricted — it is simply unconfigured,
and every user sees it. Adding the **first** row therefore does two
things at once: it grants access to that group, and it removes access
from everyone else. Groups you never mention lose the property.

> **Note:** Grant every group that needs the property in one pass. It is
> easy to add Purchasing, save, and only later discover that Engineering
> quietly lost a column they used daily.

#### View and Edit

| Checkboxes | Group can |
|---|---|
| View | Read the value; the field is shown read-only |
| Edit | Read and change the value (View is implied) |
| Neither | Nothing — the group is listed but granted no access |

A row with neither box ticked is still a rule. It keeps the property
restricted while granting that group nothing, which is how you make a
property visible to administrators only: add the groups, tick nothing.

Grants add up. A user in a view-only group and an edit group can edit.
There is no "deny" — access comes only from a granting row.

#### Administrators

Members of the Administrators group always see and edit every property,
whatever the rows say. You cannot lock an administrator out, and there is
no need to grant them anything.

#### Removing a restriction

**Deleting the last row makes the property visible to everyone again.**
That is the only way to un-restrict a property, and it is easy to do by
accident while tidying up: the pane looks like you are removing access,
but you are publishing the value to the whole workspace.

To take access away from a group, untick its boxes or delete just that
group's row while leaving at least one other row in place.

---

## Display Tabs tab

The Display Tabs tab shows the display tabs assigned to this category.
It is split into two panes:

- **Left pane** — the assigned display tabs grid
- **Right pane** — the permissions for the selected tab

### Assigned display tabs grid

Each row represents one display tab assignment. Columns:

| Column | Description |
|---|---|
| Enabled | Checkbox to enable or disable the tab directly; disabled in read-only mode |
| Display Tab | The name of the display tab definition |
| Type | The tab type (Uses, Where-Used, etc.) |
| Display Name | An optional override for the tab label shown to users |

Toggle **Enabled** directly in the row. Changes use the category editor save flow. There is no pencil button or separate sort-order/enable dialog, and double-clicking a row does not open one.

Rows can be dragged to change sort order. The sort order determines
the sequence in which tabs appear on the entity detail page.

### Adding display tabs

Click the **+** button to open the display tab picker dialog. Select
one or more tabs and confirm. The selected tabs are added to the grid
immediately as unsaved rows.

### Removing display tabs

Select a row and click the **×** button. The row is flagged for
removal in memory. The actual deletion happens when you save.

### Tab permissions

When you select a tab row, the right pane shows which workspace groups
can view and edit that tab. Permissions are loaded lazily from the API
the first time you select a tab. Changes are held in memory until you
save.

Tab permissions follow exactly the same rules as
[property permissions](#how-access-is-decided): no rows means every user
sees the tab, the first row restricts it to the groups you name,
administrators always see it, and deleting the last row makes the tab
visible to everyone again.

---

## Save behaviour

The dialog uses a fully deferred save model:

| Action | What happens |
|---|---|
| Edit a field | Marked dirty in memory. No API call. |
| Add a property | Added to in-memory VM list. No API call. |
| Remove a property | Flagged `IsDeleted` in memory. No API call. |
| Reorder properties | Sort order updated in memory. No API call. |
| Add a display tab | Added to in-memory VM list. No API call. |
| Remove a display tab | Flagged `IsDeleted` in memory. No API call. |
| Reorder display tabs | Sort order updated in memory. No API call. |
| Change perm group | Written back to VM immediately via in-memory callback. No API call. |
| Click **Save** | All pending changes flushed to the API. Dialog stays open. |
| Click **Save and Close** | All pending changes flushed to the API. Dialog closes. |
| Click **Cancel** | All in-memory state discarded. Dialog closes. No API calls. |
| Close dialog (× button) | Same as Cancel. |

### Save order

When saving, the dialog processes changes in this order:

1. Save/create the category definition (name, description, lifecycle, etc.)
2. Set assigned property IDs (add/remove assignments)
3. Update dirty property assignment fields (group, required, default value, sort order)
4. Save property permissions (upsert/delete perm rows)
5. Assign new display tabs
6. Update dirty display tab fields (sort order, display name, etc.)
7. Remove deleted display tabs
8. Save display tab permissions (upsert/delete perm rows)

---

## Dirty state and Save button

The **Save** and **Save and Close** buttons are disabled when there
are no unsaved changes. The footer shows:

- **Saved** — no pending changes
- **Unsaved changes** — one or more changes are pending

Changes that trigger the dirty state:

- Any field edit on the General tab
- Adding, removing, or reordering a property
- Editing group, required, or default value on a property
- Adding or removing a permission group on a property or tab
- Adding, removing, or reordering a display tab

---

## Technical reference

### Key files

| Layer | File | Purpose |
|---|---|---|
| Dialog | `CategoryEditorDialog.razor` | Top-level dialog, Save/Cancel buttons |
| Panel | `CategoryPanel.razor` | Hosts the General / Properties / Display Tabs tab strip |
| Properties tab | `CategoryTabProperties.razor` | Owns property VM list, lazy perm loading, SaveAsync |
| Display Tabs tab | `CategoryTabDisplayTabs.razor` | Owns tab VM list, lazy perm loading, SaveAsync |
| Properties grid | `CategoryPropertiesGrid.razor` | Data-down grid, drag-and-drop reorder |
| Display tabs grid | `CategoryTabsGrid.razor` | Data-down grid, drag-and-drop reorder |
| Prop perm grid | `CategoryPropertyPermGrid.razor` | In-memory perm grid for a single property |
| Tab perm grid | `CategoryTabPermGrid.razor` | In-memory perm grid for a single display tab |
| ViewModels | `CategoryPropViewModel.cs` | In-memory state for one property assignment |
| ViewModels | `CategoryTabViewModel.cs` | In-memory state for one display tab assignment |
| ViewModels | `PermRowVm.cs` | In-memory state for one permission row |

### API endpoints used by the editor

| Method | Route | When called |
|---|---|---|
| `GET` | `categories/{id}` | On dialog open (edit mode) |
| `POST` | `categories` | On save (new category) |
| `PUT` | `categories/{id}` | On save (existing category) |
| `GET` | `categories/{id}/assigned-properties` | On Properties tab first render |
| `PUT` | `categories/{id}/assigned-properties` | On save (add/remove properties) |
| `PATCH` | `categories/category-properties/{id}` | On save (dirty property fields) |
| `GET` | `categories/category-properties/{id}/permissions` | On first property selection |
| `POST` | `categories/category-properties/{id}/permissions/upsert` | On save (perm changes) |
| `DELETE` | `categories/category-properties/permissions/{id}` | On save (perm deletions) |
| `GET` | `categories/{id}/assigned-tabs` | On Display Tabs tab first render |
| `POST` | `categories/{id}/assigned-tabs/{displayTabId}` | On save (new tab assignments) |
| `PATCH` | `categories/category-tabs/{id}` | On save (dirty tab fields) |
| `DELETE` | `categories/{id}/assigned-tabs/{categoryTabId}` | On save (tab removals) |
| `GET` | `categories/category-tabs/{id}/permissions` | On first tab selection |
| `POST` | `categories/category-tabs/{id}/permissions/upsert` | On save (perm changes) |
| `DELETE` | `categories/category-tabs/permissions/{id}` | On save (perm deletions) |
