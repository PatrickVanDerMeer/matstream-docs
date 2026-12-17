# Explorer

The Explorer is a hierarchical tree browser for navigating and managing entities in a structured, folder-based layout. It complements the Library, which is a flat search-based surface — the Explorer is for structure-first navigation: assemblies, BOMs, projects, and other workspace structures. Warehouse folders and their contents have their own home in [Inventory](inventory.md).

The Explorer navigation entry requires `explorer.view`, and reading its entity tree requires
`entity.read`. If either grant is missing, the navigation or data is not offered; the API returns
**403 Forbidden** for a direct unauthorised request.

---

## Layout

The Explorer page (`/w/{workspaceSlug}/explorer`) is a three-pane splitter:

| Pane | Component | Purpose |
|---|---|---|
| Left (20%) | `FolderBrowser` | Folder tree — navigate workspace folders |
| Centre (60%) | `ExplorerTreeGridBrowser` | Entity tree grid — shows entities in the selected folder |
| Right (remaining) | `PropertyBrowser` | Property detail — shows properties of the selected entity |

All three panes are resizable by dragging their splitter borders, and the sizes you set are remembered per user for the next time you open the page. The preview and properties panels can also be hidden entirely; that choice is remembered too.

---

## Folder Browser (left pane)

The folder browser shows the workspace folder tree. Folders are entities of the Folder family type — they are stored in `tbl_Entity` / `tbl_EntityVer` like any other entity.

### Behaviour

- Folders load lazily on expand — root children load on first open.
- The last selected folder is persisted per workspace user (`WorkspaceUserSettingKeys.LastFolderId`) and restored on next open via `RestoreLastFolderAsync`.
- Selecting a folder updates the centre pane immediately.
- `FullRefreshAsync` reloads all currently visible (expanded) branches without collapsing the tree, then calls `RestoreLastFolderAsync` to reselect the last folder.

### Context menu

Right-clicking a folder node opens a context menu with:

| Command | Action |
|---|---|
| New Folder... | Prompts for a name and creates a child folder |
| Add Files... | Opens a file upload dialog to attach files to the folder |
| Rename | Inline rename prompt |
| Move To... | Opens `MoveToFolderDialog` |
| Delete | Deletes the folder (with confirmation) |
| Change Category... | Reassigns the folder entity to a different category |
| Details... | Opens the entity edit dialog for full property editing |

### Move To folder dialog

`MoveToFolderDialog` opens when the user selects **Move To...** from the folder context menu.

**Behaviour:**

- Displays the full folder tree in a 420px modal dialog.
- The folder being moved is shown greyed-out with an "(current)" label — it cannot be selected as its own target.
- Descendants of the folder being moved are also blocked as targets (preventing circular nesting).
- Moving a folder to its existing parent is blocked.
- The **Move Here** button is enabled only when a valid target is selected.
- On success, the `OnMoved` callback fires with the updated `FolderNodeDto` and the tree refreshes.

**API call:** `POST /api/wid/{workspaceSlug}/folders/move` with `{ Id, NewParentId }`.

---

## Explorer Tree Grid (centre pane)

`ExplorerTreeGridBrowser` displays the entities within the selected folder as a lazy-loading tree grid, rendered by `EntityTreeGridWebApi`.

### Ribbon

The Explorer ribbon (simplified layout) contains:

| Group | Actions |
|---|---|
| New | Split button: pick a template category (an Occurrence, a file-carrying Occurrence, a Folder or a Filter Item), then opens `EntityDefinitionEditDialog` to fill in details |
| Library | Pick a Library item and place it in a folder |
| Refresh | Reloads the current folder contents |
| Tools | Unit Converter |

#### Where New and Library put an item

Both follow the row you selected in the list:

| Selected in the list | The item is placed in |
|---|---|
| A folder | That folder |
| An item inside an expanded folder | The folder that item is in |
| Nothing, several rows, or a filter folder | The folder that is open in the folder tree |

The window shows the destination before anything is created. To use the open folder instead, clear the selection first. Afterwards MatStream expands the folder and selects the new item.

**New Folder** above the folder tree creates folders only, inside the folder selected in the tree.

### Columns

Columns are chosen from the **column chooser** and include built-in fields (Icon, Name, Version, Revision, Category, Lifecycle, Occ. State, Created/Modified), stock figures where relevant, and any property definition in the workspace.

#### Column layouts are saved per folder category

This is the important part, and it is easy to miss: **your column layout is remembered separately for each folder *category*, not for the Explorer as a whole.**

So if your workspace has a *Project* folder category and a *BOM Folder* category, standing in a project shows one set of columns and stepping into its BOM folder shows another — each remembers its own widths, order and visibility. Change columns while in a BOM folder and you have changed them for every BOM folder, not for projects.

Folders with no category fall back to a single shared Explorer layout.

This is deliberate: a project folder wants Client, Milestones and dates, while a BOM folder wants Part Number, Material and Manufacturer. Giving a folder type its own category is the supported way to give it its own view.

An administrator can seed sensible starting columns for a folder category, which apply until a user customises their own. Once a user changes anything, their layout wins from then on.

### Object visibility

The **Object Visibility** dropdown in the ribbon controls which categories appear in the grid — untick a category and its entities are hidden from the tree.

Like column layouts, this choice is remembered **per folder category**, not once for the whole Explorer. A *Project* folder can hide Material Requirement lines while a buyer's folder shows nothing else. Folders with no category fall back to a single shared setting.

An administrator can seed the visibility for a folder category as the workspace default, and any user can still override it for themselves — see [Grids, columns & defaults](grid-defaults.md).

### Child expansion suppression

An administrator controls expansion with **Suppress children in Explorer** on the category. Suppressed categories do not expand into sub-items, which is useful for order-line categories. Renaming the category does not change that setting.

### Bills of materials appear when you expand

When an entity in the Explorer is linked to a Library definition that has a BOM, **expanding it materialises that BOM into the tree**. Each BOM line becomes a real entity in the project — with its own lifecycle, properties and history — rather than a read-only preview of the library structure.

This happens on first expand and needs no action from you. Rows created this way are marked as **inherited**, showing they came from the definition's BOM rather than being placed by hand.

It matters because those rows are what procurement acts on: an engineer expands an assembly, selects a part, and moves it to *Ready for Procurement*. Until the assembly has been expanded at least once, its parts do not exist as individual entities and cannot be actioned separately.

If a line is later removed from the Library BOM but the project entity has already been ordered against, the row is kept and flagged as **orphaned** rather than deleted, so procurement history is not lost.

### Linking entities

Entities can be linked to definitions (Library entities) via drag-and-drop or the **Link Definition** context action, which opens `EntityDefinitionSearchDialog`. If a version conflict is detected on link, `DefinitionLinkOverrideDialog` offers resolution options.

### Move an item to another folder

Right-click a directly placed folder or occurrence and choose **Move To...**. Select the destination folder and click **Move Here**. The action requires `entity.update` and `entity.read`, plus applicable record permissions.

Move is offered for placements directly under a Root or Folder. Inherited BOM rows and lines owned by another item cannot be relocated with this command. Folder moves also reject the current parent, the folder itself and its descendants. After a successful move, Explorer refreshes; a moved folder also refreshes the folder tree.

For change notifications, select items and use [Subscribe](subscriptions.md).

### Deleting a project

Select a Project row in the tree and choose **Delete** to open the **Delete project** dialog.

- **A project with content cannot be deleted.** If it still holds folders, tasks, milestones or documents, the dialog shows how many items remain and disables **Delete project**. Remove them first.
- **Project-owned Library items need a decision.** For every Library item the project owns, the table shows its category and lifecycle state and lets you choose **Return to Library** (default) or **Delete with project**. **Return all** sets every row to return; **Delete all possible** sets every row that may be deleted to delete. An item that cannot be deleted — for example because it is in use — shows the reason and can only be returned.
- **An empty project with no owned items** only asks you to confirm that deleting it cannot be undone.

See [Project-specific items](library.md#project-specific-items) for how items become project-owned.

### Editing nested inherited assembly lines

Editing or revising an inherited assembly line creates a project-specific copy. For a nested line, MatStream also creates any containing assembly copies that are needed, from the top down, and reuses copies already created for that placement. Shared Library rows and other project placements keep their original data.

The complete ancestor chain is created in one transaction. Source visibility and parent modification permissions apply at each level, including the lifecycle state of a newly copied parent. A denied permission, stale followed version, invalid pin, cycle, or failed write rolls back the whole chain. Copies preserve the resolved source-line version, properties, revision, lifecycle, quantity, unit, order and part-version reference rule.

If the same shared row resolves to several project placements, MatStream asks you to create the containing assembly copy in the intended project first. Refresh Explorer and select its inherited child again. It will not choose a project automatically. A containing copy that has been retargeted or moved out of the project must also be refreshed and selected in its current placement.

### Deleting an assembly placement that has project copies

When you delete an assembly placement whose BOM lines were copied into the project, the **Delete assembly occurrence** dialog lists each project-specific copy with its lifecycle state and any material requirement or order that covers it. For each copy choose **Keep in folder** — it moves to the folder that contains the assembly — or **Delete**. A copy that cannot be deleted can only be kept. **Keep all** and **Delete eligible** set every row at once; **Delete assembly** completes the deletion.

If there are no project copies, a plain confirmation is shown instead.

### Selection

When a row is selected, `SelectedEntityChanged` fires and the right-hand `PropertyBrowser` updates to show that entity's properties. Selection is fire-and-forget (lazy) to avoid blocking UI responsiveness.

Double-clicking a row opens the entity edit dialog. Double-click works even if the row was not previously selected — the event reads from `args.RowData` directly, not from the cached `_selected` field.

---

## Property Browser (right pane)

`PropertyBrowser` shows structured property data for the currently selected entity. It has two tabs: **Occurrence** (occurrence-level properties) and **Definition** (definition-level properties).

### Layout

- A mini-ribbon below the tab header contains an **Edit** (pencil) button. The ribbon height matches the Explorer header for visual alignment across all three panes.
- Properties are displayed in a resizable two-column grid (Name / Value). Column widths can be adjusted by dragging the column separator.
- Properties are grouped into accordion sections, one per property group as configured in the workspace.

### Behaviour

- Changing the selected entity in the centre pane triggers `@key="property-browser"` keyed re-render if needed, ensuring stale data is not displayed.
- The expanded/collapsed state of accordion sections is persisted per user via `WorkspaceUserSettingKeys.ExplorerPropertyBrowserAccordion`.
- The Edit button opens the full entity edit dialog for the currently displayed entity.

---

## Entity placeholder support

Entities whose category allows file attachment support an `IsPlaceholder` flag (`EV_IsPlaceholder` in `tbl_EntityVer`). A placeholder entity has no attached file — it acts as a structural reservation in the Explorer tree.

Visual indicators in the Explorer grid:

- Placeholder entity (intentional): placeholder icon
- File entity with no file attached (unintentional): warning icon

The placeholder checkbox is on the **Attached File** tab of the edit dialog, which is only shown for categories that allow file attachment.

---

## Keyboard and UX notes

- The folder tree restores the last selected folder automatically on page load.
- Renaming a folder preserves its position in the tree without full reload.
- Moving a folder via `MoveToFolderDialog` triggers a `FullRefreshAsync` on the folder tree after success to reflect the new position.
- The search overlay in the Explorer ribbon applies quick text filtering to the entity grid.

---

## Grants used by Explorer actions

| Action | Required grant |
|---|---|
| Open Explorer | `explorer.view` |
| Read the tree | `entity.read` |
| Create or insert an entity | `entity.create` |
| Delete | `entity.delete` |
| Link or unlink a definition | `entity.update` |
| Change category / lifecycle / state | `entity.category.change` / `entity.lifecycle.change` / `entity.state.change` |
| Share externally or manage share recipients | `share.create` |
| Export to Excel | `reports.export` |
| View the Stock tab | `stock.view` |
| Adjust stock and add or remove stock positions | `stock.manage` |
| Reserve or release stock | `stock.reserve` |
| Create or cancel a purchase order | `procurement.order` |
| Receive a purchase order | `procurement.receive` |

The Stock and Procurement ribbon tabs appear only when both the selected row and the effective
grants make them relevant. Record-level and lifecycle permissions remain in force as a second
layer.

---

## Related

- [Library](library.md) — flat search surface for entities
- [Folders](folders.md) — folder tree and folder operations
- [Categories](../admin/categories.md) — configure entity types shown in the Explorer
- [Files & documents](../entities/files.md) — file entities and placeholders
- [Lifecycle](../entities/lifecycle.md) — moving entities between states from the Explorer
- [Stock management](stock.md) — how requirements and orders reach the ledger
- [Property Browser](property-browser.md) — the right-hand pane, including multi-row editing
- [Grids, columns & defaults](grid-defaults.md) — column layouts, object visibility and workspace defaults
- [Filter Items & Snapshots](filter-items.md) — saved queries placed in the tree
- [Uses & Where Used](where-used.md) — structure and impact analysis
