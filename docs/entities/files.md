# File & Document Management

MatStream stores files against entity versions. Each revision of an entity can have its own set of file attachments, so the right file is always associated with the right version of a part, assembly, or document.

---

## File attachments

A file-carrying item stores its primary file on an entity version. Categories control whether a stored file is allowed or required. Supporting documents can be separate file entities linked through a configured **Documents** tab; multiple images can be managed through a [Photo Gallery](../features/photo-gallery.md). There is no universal Files tab on every category.

Typical files include PDF drawings, CAD files, images, inspection certificates, spreadsheets and Word documents. Use the stored-file section when available on a file-carrying item, or the configured Documents workflow for linked document records.

To upload into a folder, right-click it in Explorer and choose **Add Files...**. Select files, review each queue row's name and category, then **Upload**. This creates file entities placed in the folder, rather than attaching every uploaded file to the folder's own version. Library uploads create definition records instead. Review any duplicate/new-version confirmation and individual failures.

You can also drag files from Windows Explorer onto a regular folder in the Explorer tree or grid, or into the open folder's empty grid area. **Add documents** opens with the destination folder and queued files. Review or edit filenames and select categories before clicking **Upload**. Dropping alone does not upload anything; **Cancel** discards the queue. Filter folders cannot receive dropped files, and dropping onto a file does not use its containing folder. Drop files themselves rather than a Windows folder.

When a full filename matches exactly one existing document in the destination folder, its category is selected automatically. Multiple matches require you to choose a category. This initial check sends filenames only. When you click **Upload**, MatStream compares SHA-256 and file size with the existing file before asking about a new version. Identical content is skipped without creating a version; changed content requires confirmation. Existing document identities and links are retained when adding a version.

Library uses the same review and comparison flow. Drop files into the empty area of Library results, onto an enabled Definition category in **Category Filter** that allows direct file attachments, or use a category's **Add from files** action. Category drops select that category for new files. Family headings and categories without direct file support reject drops. A unique full-filename match in Library selects the existing definition's category. New files dropped into empty Library space require you to select a category. Multiple matches require a category choice. Nothing is uploaded until you click **Upload**, and unchanged files do not create a version.

### Add a new version by dropping a file

1. Drag one file from Windows onto the item with the **same name**, in the Explorer list or in the Library results.
2. Click **Add version** to confirm. Nothing is uploaded until you do.

If the file has a different name, MatStream warns you and shows both names. You can still add it; the item keeps its own name.

MatStream does not ask when you cannot change the item, for example because of your rights, its state or a check-out. It tells you instead. Several files cannot be dropped on one item.

<!-- AI: Only rows that already have a stored file accept the drop. A file name that differs from the item name (case ignored) gets a warning and can still be added. Needs the file upload and entity update rights. Before asking, the screen checks whether the user may edit the item and whether the file is checked out; the server checks rights and state again on upload. Identical content adds no version. Explorer folders that cannot receive dropped files, such as filter folders, also refuse this. -->

A new version can inherit its stored file until it is replaced. Historical versions keep their version-specific references, subject to guarded version purge and other retention controls. Check category version policy before assuming a save creates a separate snapshot.

---

## PDF viewer

MatStream can open an attached PDF in a viewer when you double-click an item, instead of opening its details. Open your account menu → **Settings → Workspace Settings** and set **Open attached PDF on double-click instead of item details**. Click **Apply** to save your personal choice for the workspace. Items without an attached PDF still open details, and **Open details** remains available explicitly.

Opening attached PDFs is enabled as the workspace default. An existing personal choice takes precedence. A workspace administrator can select the desired choice in the same dialog and click **Use this choice as the workspace default**; this does not overwrite other users' saved preferences.

## Paste into the Documents tab

1. Copy a file in Windows Explorer.
2. Open an editable entity's **Documents** tab and click the grid outside a text editor.
3. Press **Ctrl+V**. You can also try right-clicking the grid and choosing **Paste**, when the browser exposes the copied file to that command.
4. In **Add documents**, review the queued files and select the appropriate category.
5. Click **Upload** to proceed, or **Cancel** to leave them unuploaded.

Pasting queues files for review; it does not upload them immediately. Pasting ordinary text into a text field keeps its normal text-editing behavior. The tab must support adding files, and your user must have the required permissions.

Clipboard file support depends on the browser and what Windows exposes. If the Paste menu cannot read a file, it offers guidance to use **Ctrl+V** or **Add File** instead. Browser clipboard APIs may expose an image with a generated name; review the upload queue before continuing.

In a Windows Chrome test, **Ctrl+V** preserved the name and size of a PNG file copied in Explorer. The **Paste** menu could not read that same file, even after clipboard access was allowed. If you encounter this, use **Ctrl+V** in the Documents grid.

---

## Multi-file upload

The multi-file upload dialog lets you queue and upload several files at once. A progress grid shows the upload status of each file. The selected upload workflow determines whether files create folder occurrences or Library definitions. Inspect the per-file results; an upload batch can contain successes and failures.

---

## File check-out and check-in (via MatStreamConnect)

For users who need to edit files locally (e.g. open a drawing in AutoCAD and save changes back), MatStream supports a check-out / check-in workflow via the [MatStreamConnect](../integrations/matstream-connect.md) background application.

### Checking out a file

On a file attachment, click the **Open** link. This launches `matstream://` in the browser, which MatStreamConnect handles:

1. MatStreamConnect downloads the file to a local checkout folder (`%LOCALAPPDATA%\MatStream\MatStreamConnect\Checkout`).
2. The file is locked on the server — other users are notified it is checked out.
3. The file opens with the Windows default application (e.g. AutoCAD, Excel).

### Checking in

Connect watches whether the local file is still locked by an application. Once it can open the file exclusively, it compares the bytes with the original download using SHA-256:

- **Changed:** automatically upload the file, release checkout, and create the check-in version. There is no confirmation prompt and no success popup for automatic check-in.
- **Unchanged:** automatically undo checkout and release the lock, without creating a new version.
- **Check-in failed:** keep the checkout available for manual retry, except when ownership has been removed or taken over (see recovery below).

Save the file before closing it. File-lock detection is not application-exit detection; an application that releases the lock early can trigger the watcher while its window remains open.

To check in manually, right-click the Connect tray icon, select the file, and choose **Check in…**. Manual check-in uploads the local copy and reports success; the unchanged-file shortcut above belongs to automatic close handling. **Show in Explorer** selects the local copy.

Checkout tracking and watchers are held in memory. Exiting or restarting Connect does not restore the tray list or watchers, and can leave local copies and server checkouts behind. Preserve unsaved/local edits before restarting; do not assume restart releases the server lock.

### Recovery after a rejected check-in

If the server returns 403 or 409 because checkout was removed or taken over, Connect removes its stale tray entry and attempts to move the edited local file to:

```text
Documents\MatStream Connect\Recovered\<name>_recovered_<timestamp>.<extension>
```

A warning displays the recovered path. If moving the file fails, the local copy remains in `%LOCALAPPDATA%\MatStream\MatStreamConnect\Checkout`. These edits have **not** been saved to MatStream. Keep the recovered file, resolve access/checkout ownership, and arrange a new authorized upload. Other check-in failures show an error and retain the tracked checkout for retry.

### Inventor assets after check-in

A successful check-in of `.ipt` or `.iam` starts background GLB generation for the version returned by check-in. With an Inventor Thumbnail property configured, Connect also extracts and uploads the embedded thumbnail. Asset failures are logged and do not undo the file check-in. See [Inventor automatic previews](../integrations/inventor-3d-model.md#automatic-preview-after-inventor-check-in) and [Connect application settings](../integrations/matstream-connect-reference.md#application-settings-and-inventor-thumbnails).

### Undo checkout

If you want to discard your local changes and release the lock without uploading:

1. Right-click the MatStreamConnect tray icon.
2. Select the file from the checked-out files list.
3. Click **Undo Checkout**.

The local file is deleted and the lock is released. The entity retains the original file version.

### Read-only open

If someone else has already checked out a file, clicking Open shows a prompt:

> *"This file is already checked out by [user]. Do you want to open it read-only?"*

Choosing Yes downloads the file without locking it and sets its Windows read-only attribute. An explicit `matstream://open?storedFileId=…&fileName=…&mode=readonly` link requests the same behavior directly. Read-only downloads are not listed in the checkout tray, cannot be checked back in through Connect, and have no automatic cleanup watcher.

---

## File placeholder

Entities whose category allows file attachment (**Is a file** set to **Allow file attachment** in the [category editor](../admin/category-editor-dialog.md)) can be marked as **placeholders** — they represent a file that will exist but is not yet available. Placeholder entities show a distinct icon in the Explorer tree so the team knows a file is expected.

To mark an entity as a placeholder:

1. Open the entity edit dialog.
2. On the **Attached File** tab, tick the **Placeholder** checkbox. The tab and checkbox appear only when the category allows file attachment.
3. Save.

---

## Storage

Files are stored by an internal storage key, decoupling the logical attachment from the physical file. Attachments reference a stored file; they do not own it.

### Identical files are stored once

Every upload is hashed with **SHA-256** as it is written, and matched against the workspace's existing files on both hash and byte length. If the content is already held, the new copy is discarded before it reaches permanent storage and the attachment simply points at the file that was already there.

This is why:

- Attaching the same specification to fifty items costs the storage of one file.
- Re-uploading a file you already uploaded is free, and instant to store.
- Checking a file back in **unchanged** creates no new stored content.

Deduplication is scoped to the workspace — one tenant's files are never matched against another's.

!!! note "Deduplication does not merge your attachments"
    Two entities attached to the same content still have their own attachment rows, their own names and their own version history. Only the bytes are shared, and only inside one workspace.

### Reclaiming space

Stored content that no entity version references any longer is cleaned up by a background sweep, so deleting attachments eventually returns the disk space without any manual step.

---

## Related

- [MatStreamConnect](../integrations/matstream-connect.md) — background application for check-out / check-in
- [Explorer](../features/explorer.md) — folder and file navigation
- [Folders](../features/folders.md) — attach files to project folders
- [Revisions](revisions.md) — how new revisions relate to file attachments
