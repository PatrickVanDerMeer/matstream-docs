# Folders

Folders let you organise entities into a hierarchical tree structure within the workspace. They are visible in the [Explorer](explorer.md) left pane, or in [Inventory](inventory.md) for Warehouse folders and their contents, and provide a file-system-like navigation model alongside the flat [Library](library.md) search surface.

---

## What is a folder?

In MatStream, folders are first-class entities. They are stored in the same database tables as parts, assemblies, and documents — they just belong to a Folder family category. This means folders can have properties, lifecycle states, file attachments, and any other behaviour that regular entities have.

---

## Navigating folders

The **Explorer** left pane shows the workspace folder tree. Click a folder to load its contents in the centre pane. Expand a folder by clicking the arrow to see child folders.

The last folder you selected is remembered and restored when you return to the Explorer.

---

## Folder context menu

Right-click any folder in the tree to access:

| Action | Description |
|---|---|
| New Folder… | Create a child folder — you are prompted for a name |
| Add Files… | Upload one or more files directly to this folder |
| Rename | Rename the folder inline |
| Move To… | Move the folder to a different parent (see below) |
| Delete | Delete the folder and all its contents (with confirmation) |
| Change Category… | Reassign the folder entity to a different category |
| Details… | Open the full entity edit dialog to edit properties |

The **Edit** (pencil) button above the folder tree also opens the folder's details.

---

## Moving a folder

Select **Move To…** from the folder context menu to open the Move dialog. The full folder tree is shown in the dialog. Select a target folder and click **Move Here**.

**Rules:**

- A folder cannot be moved into itself.
- A folder cannot be moved into any of its descendants (prevents circular nesting).
- Moving a folder to its existing parent does nothing.

After a successful move, the folder tree refreshes to show the new position.

---

## Attaching files to folders

Use **Add Files…** from the context menu to upload files directly to a folder entity. Select the files, review their names and file-carrying occurrence categories in the upload queue, then click **Upload**. The upload creates file entities placed inside the folder; it does not attach all selected files to the folder's own current version. Where an existing file is detected, review any new-version confirmation before proceeding.

---

## Entity placeholder (file-carrying categories)

Entities whose category allows file attachment support an **IsPlaceholder** flag. A placeholder entity reserves a slot in the folder tree without having an attached file yet. This is useful when you know a file will exist (e.g. a drawing is being created) but it is not ready to upload.

Visual indicators in the Explorer grid distinguish placeholders from entities that unexpectedly have no file:

- **Placeholder icon** — intentional placeholder, file not yet available
- **Warning icon** — file entity with no file attached (unintentional gap)

---

## Folder permissions

Folder access follows the same permission model as all other entities: workspace grants,
lifecycle-state permissions, and the entity permission list all apply. Opening the tree needs
`explorer.view` and `entity.read`; if the user cannot read a folder entity, it does not appear in
their Explorer tree.

---

## Related

- [Explorer](explorer.md) — the three-pane browser where folders are visible
- [File & document management](../entities/files.md) — file attachments and check-out
- [Access control](../platform/core-concepts.md) — permission model
