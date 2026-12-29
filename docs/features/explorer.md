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
| Refresh | Reloads the current folder contents |
| Tools | Unit Converter |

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

A Library item that has a bill of materials (BOM) shows its parts when you expand it in Explorer. You do not have to add them yourself. These rows are called **inherited lines**.

An inherited line is **not a separate copy**. It is the same line you see in the Library, shown inside your project. So:

- A change to the line in the Library also shows in your project.
- Every project that uses the same assembly shows the same line.
- If the assembly is set to a fixed version in your project, you keep seeing the lines of that version.

When you change something on an inherited line in your project, MatStream first makes a **project copy** of that line and changes the copy. See [Changing an inherited line](#changing-an-inherited-line).

If a line is removed from the Library BOM, it also disappears from projects that follow the latest version. Projects that use a fixed version keep the row. A project copy stays in the project.

### Linking entities

Entities can be linked to definitions (Library entities) via drag-and-drop or the **Link Definition** context action, which opens `EntityDefinitionSearchDialog`. If your item already has property values that differ from the Library item's values, MatStream shows both and lets you choose, per property, whether to use the Library value.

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

### Changing an inherited line

You can give a line a different value in one project, for example another position number or a serial number, without changing the Library.

**How it works**

1. Expand the assembly in your project and select the line.
2. Change the value, for example by double-clicking it in the right-hand pane, and click **Save**.
3. MatStream makes a project copy of the line, saves your value on the copy and selects the copy.

The line now shows **project copy** next to its name. The Library line and other projects do not change.

**These changes make a project copy**

- Changing a value or thumbnail on the **Occurrence** tab of the right-hand pane, also for several selected lines at once
- Saving the line in the edit dialog (double-click the line, or **Rename**)
- **Quantity and unit** in the ribbon
- Changing its lifecycle state, or **Change lifecycle**
- **Change category**
- Changing its revision
- **Link Definition** or **Unlink Definition**
- Releasing it for production or procurement

No copy is made when you only look at a line, when you save a value that is the same as before, or when the save is refused.

!!! warning "What still changes the Library"
    Changes on the **Definition** tab always change the Library item itself, for everyone.

**You cannot delete an inherited line.** It belongs to the Library assembly, so **Delete** shows a message and nothing is removed. Making a project copy first is not a way to leave the part out of a project. To remove the line for everyone, edit the assembly in the Library.

!!! tip "Leaving an option out of one project"
    You cannot delete an inherited line, but you can replace it:

    1. Once, create an item in the Library called **Option not selected**, with nothing under it.
    2. In the project, right-click the line and choose **Link Definition**.
    3. Pick **Option not selected**, then close the window.
    4. Rename the line to **Option not selected**, so nobody mistakes it for the old part.

    Only this project changes. The line stays visible, so people can see the option was left out on purpose.

    It is still a real line: it keeps its quantity and position number. Check that it is not ordered by mistake.

**Getting the original line back**

Delete the project copy. The Library line appears again, as it is in the Library now, and follows the Library again. Changes you made on the copy are lost.

MatStream asks you to review the references. Tick **Remove linked occurrences for the selected items**, then choose **Delete**. You need the permission to delete items that are in use. If you do not have it, ask an administrator.

Linking the original part again is not the same: the line then stays a project copy and no longer follows the Library.

**Released and ordered lines cannot be deleted**

Nobody can delete these lines, also not an administrator:

- A **released** line: its state is a final state, such as **Released** or **Obsolete**.
- An **ordered** line: a purchase requirement was made from it.

MatStream shows a message that says which of the two applies.

When you delete a **whole assembly**, such lines can only be set to **Keep in folder**. They move to the folder that contains the assembly.

To delete a released line, first change its state back with **Change State**, if the lifecycle allows it. A line with a purchase requirement can only be deleted once that requirement no longer uses it.

**After a line has a project copy**

- The copy keeps its own values. Later changes to the Library line **do not** appear on the copy, not even for values you never changed.
- Changing the copy again changes the same copy. No second copy is made.
- On the copy you can also change quantity and unit in the right-hand pane.
- Each placement of an assembly gets its own copy. If the same assembly is in a project twice, changing a line under one does not change the other.
- There is no button to turn a copy back into an inherited line.

**Common questions**

| Question | Answer |
|---|---|
| I changed a value in my project. Did the Library change? | No, if the line shows **project copy**. |
| I changed the Library. Why does one project still show the old value? | That line has a project copy. Change the value on the copy too. |
| How do I change it for all projects? | Change the line in the Library. Lines that already have a project copy keep their own values. |
| How do I change the quantity of an inherited line? | Select the line and use **Quantity and unit** in the ribbon. The right-hand pane only allows it after the line has a project copy. |
| Can I remove a part from the assembly in one project only? | Not by deleting it. Replace it with an **Option not selected** item using **Link Definition**. |
| How do I undo a replaced line? | Delete the project copy. The Library line comes back. |
| Can a released or ordered line be deleted? | No, by nobody. When you delete its assembly, the line is kept in the folder. |
| Why was my change refused? | You need permission to change the line and the assembly above it, and their lifecycle states must allow changes. Nothing is copied when a change is refused. |

#### Lines inside sub-assemblies

For a line several levels deep, MatStream also copies the assemblies above it where needed, and reuses copies that already exist. If a step is not allowed, nothing is copied.

Sometimes MatStream cannot tell which project placement you mean, because the same line appears in more than one. It then asks you to make a copy of the assembly above it first. Change a value on that assembly in the right project, refresh Explorer, and select the line again.

### Deleting an assembly placement that has project copies

When you delete an assembly placement whose BOM lines were copied into the project, the **Delete assembly occurrence** dialog lists each project-specific copy with its lifecycle state and any material requirement or order that covers it. For each copy choose **Keep in folder** — it moves to the folder that contains the assembly — or **Delete**. A [released or ordered line](#changing-an-inherited-line) cannot be deleted and can only be kept. **Keep all** and **Delete eligible** set every row at once; **Delete assembly** completes the deletion.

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
