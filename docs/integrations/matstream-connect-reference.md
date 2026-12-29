# MatStream Connect reference

For installation and login, start with [MatStream Connect](matstream-connect.md). For a guided CAD setup, use [Inventor](inventor/index.md).

MatStreamConnect runs in the background on Windows, is accessed through the system tray, and bridges local tools — Autodesk Inventor via iLogic, the browser's *Open* links — and the MatStream API. It does what a browser cannot: run commands from a CAD rule, open a stored file in its native application and check it back in, and push files that were just exported on the workstation.

---

## Installation

MatStreamConnect is a portable Windows x64 application. [Download, extract and run it](inventor-downloads.md) from a writable folder such as `%LOCALAPPDATA%\Programs\MatStream Connect`. No installer, administrator rights, or separate .NET installation is required.

Workspace administrators can change **MatStream Connect download URL** under **Configuration → System Settings → Workspace Defaults**. The browser's **Connect required** dialog reads that setting whenever Connect is unavailable. The default points to the latest public portable ZIP; an organization may supply its own HTTPS ZIP or setup page. Leave the field blank to hide the download button. Changes and intentionally blank values survive setup and migration reruns.

On launch Connect registers the `matstream://` URI scheme and `HKCU\Software\MatStream\MatStreamConnect\ExecutablePath` for the current Windows user. The iLogic rules use that executable registration, with a fallback to the legacy startup entry. Launch Connect once after moving its folder. **Open on Windows logon** is optional and off for new users.

---

## Setup window

The first start — or **File → Login…** later — opens a shared **Workspace** field and two tabs, in this order:

| Tab | Fields | Use |
|---|---|---|
| **User login** | Email and Password, or **Continue with Microsoft / Google** | Interactive Inventor publishing and browser file opening, check-out and check-in as yourself. Social sign-in opens the browser and returns to Connect. |
| **API key login** | **Client ID** and **Client secret** | A trusted integration such as Vault Job Processor. No integration-account or executing-user email is entered here. Each publish request supplies its own executing user. |

Paste the workspace address from your browser, such as `https://app.matstream.com/w/abc123`. A line below the field shows the resolved Core server and workspace. The saved login mode selects the initial tab; switching tabs does not log in or change saved credentials.

**Remember me** applies to the selected login method. With it checked, Connect remembers the connection across restarts. API-key credentials are protected for the current Windows user using Windows DPAPI. With it unchecked, credentials remain in memory and the next start needs login. Social sign-in remembers tokens rather than a password.

### API-key connection and publishing

Create a key in [Manage → Workspaces → API Keys](../admin/api-keys.md), copy its one-time secret, and enter the Client ID and secret on **API key login**. Connect verifies the key and returns only its workspace routing; it receives no user session or bearer token at this stage. The status bar reports an **API key connection**, not an integration user's email.

For a Vault job, the initiating MatStream Connect User login ID and email travel with the job. Connect exchanges the key plus that executing email for a workspace-scoped token and MatStream checks that person's active account, Editor membership and normal publishing permissions. Free-plan Editors are supported. Missing or unauthorized executing users stop publishing; neither the key creator nor Job Processor's Vault account is used as a fallback.

The key belongs directly to the workspace. Manage has no **Bound User** field or **Publish as releasing user** toggle. Changing workspaces requires a key for the intended workspace. Use **User login** for interactive file check-out/check-in, which needs a normal user session.

**Log out** ends the session but retains a remembered API key. **Forget saved API key**, on the API-key tab, removes it explicitly. Switching successfully to User login also removes the shared saved key. Revoked or rejected key credentials are removed; temporary outages retain them for retry. If the secret is lost, create and configure a replacement before revoking the old key.

### Workspace addresses

Recently used workspaces are offered in the dropdown (up to ten entries). Click the × beside an entry to remove it from history; this does not revoke workspace access or change the active connection. Developers connecting to a local environment paste the local web-app or API address the same way (`https://localhost:7053/w/<slug>`); Connect maps it to the matching Core API.

A **slug alone always selects the internet service**, even after a local test: `v4hyl7` signs in at `https://core.matstream.com`. Hosted app, Manage, and tenant API addresses also resolve to that Core server. For local testing, enter an explicit URL such as `https://localhost:7053/w/0cmro4` (local web app) or `https://localhost:7273/w/0cmro4` (local Core). The known local web and tenant ports resolve to Core on port 7273; an explicit custom Core server and port are preserved. Connect repairs the old hosted `api.matstream.com` Core setting when loading it; local settings remain local.

---

## Configuration file

Worker connection settings are stored in `%APPDATA%/MatStream/MatStreamConnect/job-processor.json`. User connection settings are stored separately in `%APPDATA%/MatStream/MatStreamConnect/User/connection.json`. The setup window manages both profiles; there is normally no reason to edit these files. Their encrypted credentials are also stored separately, so signing out of the User connection does not remove the worker API key.

| Field | Description |
|---|---|
| `CoreBaseUrl` | The Core API Connect signs in against (`https://core.matstream.com` for the hosted service); the workspace resolver supplies its separate tenant API address |
| `WorkspaceSlug` / `WorkspaceId` / `WorkspaceName` | The workspace, resolved at login |
| `TenantApiBaseUrl` | The Tenant API for that workspace, filled in by the resolve call |
| `WorkspaceEntry` / `WorkspaceHistory` | What was typed, and the recent list |
| `AuthenticationMode` | The saved User or API key login mode; selected through the login tabs |
| `RememberMe`, `DebugMode`, `WindowVisible` | Session persistence, diagnostic logging, and whether the main window is restored as visible |
| `InventorThumbnailPropertyDefId` | Optional positive property definition ID; null/empty disables Inventor thumbnail upload |
| `InventorThumbnailTarget` | `LinkedDefinition` (default) or `Document`; see Application settings below |

An empty or unreadable file is treated as "not configured" and opens the setup window. API-key secrets are not stored in this JSON file; they are encrypted under `%APPDATA%\MatStream\MatStreamConnect`.

---

## Main window and tray

- The main window's title bar shows the installed version (**MatStream Connect — *version***). Quote it when you report a problem or check that a moved folder runs the build you expect.
- **Double-click** the tray icon, or **Open** from its menu, shows the main window. Closing the window hides it again; **File → Exit** stops Connect.
- **Queue** lists publish commands waiting or running; **Activity** is the live log every command writes to.
- **File → Log Files…** opens the log folder (`%APPDATA%\MatStream\MatStreamConnect\`). **Settings → Debug mode** makes the log verbose — turn it on when something misbehaves, then send the newest file.
- **Settings → Open on Windows logon** controls the `Run` entry described above.

The tray menu also lists files currently checked out through Connect, with **Check in…**, **Undo checkout**, and **Show in Explorer** actions. Opening an already locally checked-out file again selects its local copy in Explorer.

- **File → Login…** or tray **Change workspace…** opens connection setup. Use it to choose the workspace before publishing or opening files.
- **File → Logout** or tray **Log out** clears the active session and saved tokens after confirmation. It does not clear the separately remembered password credential; do not describe logout as deleting all saved sign-in data.
- The main status bar shows connection state and workspace. User login shows your email; API-key mode shows **API key connection**. The tray icon uses the MatStream M with a green connected or red disconnected status dot. Windows may place the icon under its hidden-icons arrow.
- Tray **Start at login** controls the same startup registration as **Open on Windows logon**.
- Tray **Settings…** and **Settings → Application settings…** open the application settings dialog described below.

## Desktop and Job Processor installation

Use one stable installation, such as `%LOCALAPPDATA%\Programs\MatStream Connect`, for Windows startup, iLogic discovery and Job Processor. The program itself is `current\MatStreamConnect.exe` in that folder; [updates](matstream-connect.md#updates) replace the `current` folder and keep its location. Launch Connect once after moving the installation so its per-user registrations point to that location.

Connection settings live in the Windows profile. iLogic Job Processor jobs use the running Connect application's active workspace and API-key connection; legacy separate worker destination files are ignored. **Forget saved API key** therefore also removes that Windows user's worker credentials. A worker running under another Windows account must configure its own protected credentials.

The Job Processor path runs headlessly: it uses the job's captured executing email and never opens login or borrows an interactive user session. Deploy the updated Connect and matching Core/tenant APIs together; an older build may not show the API-key tab.

## Application settings and Inventor thumbnails

Connection setup and application settings are separate dialogs. In **Settings → Application settings…** (or tray **Settings…**), edit the fields and click **Save**; **Cancel** discards edits.

| Setting | Meaning and constraints |
|---|---|
| Open on Windows logon | Register or remove the per-user Windows startup entry |
| Debug mode | Enable verbose diagnostic logging; failures are also logged with debug mode off |
| Updates | **Install automatically** (default), **Ask me first** or **Off**. See [updates](matstream-connect.md#updates). Stored per Windows user in `%APPDATA%\MatStream\MatStreamConnect\updates.json` |
| Thumbnail PropertyDefinition ID | A positive whole number identifying a MatStream property definition with the **Thumbnail** datatype. Leave empty to disable thumbnail upload. The property must be assigned to the intended target category. |
| Thumbnail target: Unambiguously linked entity (recommended) | Stored as `LinkedDefinition`. The API requires exactly one linked entity with the configured property. Zero eligible links or multiple eligible links return a conflict; Connect never guesses a target. A successful changed thumbnail uses the linked entity's versioning behavior. |
| Thumbnail target: Checked-in Document | Stored as `Document`. Write the thumbnail onto the Document version returned by check-in, without creating a second Document version for the thumbnail. |

These application settings control thumbnail extraction after successful check-in of an Inventor `.ipt` or `.iam` file, when check-in returns a valid entity version. It reads the embedded Inventor thumbnail and uploads PNG through the thumbnail API. This check-in path is separate from the shared model-publishing rule described below and the legacy `--publish-model` GLB command.

The server enforces entity update access and property/lifecycle rules. The logged outcome can be written, unchanged, or skipped by rules. Extraction errors, ambiguous links, and permission failures are logged under `Thumbnail`; they do not roll back check-in or suppress GLB generation. See [Thumbnail properties](../admin/properties.md#thumbnail-properties) for property configuration.

## Latest previews from model publishing

The shared `MatStream_PublishModel.iLogicVb` rule exports model metadata, the saved thumbnail and a GLB. The same rule works in desktop Inventor and Vault Job Processor's Inventor Server. It does not read the assembly BOM or save changes to the CAD sources. Drawings continue to supply their PDF and parts list separately.

Standalone export tests have passed on the installed Inventor Server **2025.5** and **2027.2** engines, without using Vault or Job Processor. The tests cover part and assembly GLBs, the saved thumbnail and empty-identity skipping, and verify that source files remain unchanged.

In **Configuration → Import Definitions → Inventor Model Item → Main Item (Metadata)**, use **Inventor model previews** to configure:

- **Replace latest thumbnail**: upload the exported PNG to the current item's Thumbnail property.
- **Thumbnail property**: choose the target property, or use the category's single assigned Thumbnail property. Assign it to each target model category through Categories → Properties. Ambiguous or invalid assignments cause a publishing error.
- **Replace latest GLB for the 3D viewer**: replace the current item's Viewer3D asset.

Both replacement options default to enabled and can be changed independently. Setup assigns the bootstrap Thumbnail property to its model categories without replacing administrator customizations. The controls govern uploads when a rule supplies preview files; disabling an upload does not alter the rule's export code.

Preview uploads create no additional item version or revision. A later publish replaces the current previews; this workflow does not maintain a separate preview history or purge previously stored files. Existing PDF and BOM preservation behavior is unchanged.

Inventor Server may reject `Document.Thumbnail`. The shared rule then reads the saved PNG preview from a temporary, read-only source copy using Windows structured storage. A model without a readable saved preview reports a thumbnail warning and can still publish metadata and GLB. GLB export failures fail the job rather than report a successful preview upload. Models with both Part Number and Stock Number empty are skipped before either export.

API key publishing still requires the executing user's email and permissions. Validation-only runs export and validate the preview artifacts but do not upload them.

## Workspace selection and session restoration

On startup Connect first tries to restore its remembered session. During normal startup it can also use the remembered email/password when token restoration fails. Microsoft/Google sign-in stores session tokens, not a provider password. Tokens and remembered password credentials are stored separately under `%APPDATA%\MatStream\MatStreamConnect`, protected with Windows DPAPI for the current Windows user.

After authentication, workspace selection follows this order:

1. Restore the saved workspace if it is among the user's active workspaces (ID first, then slug).
2. Otherwise select the user's valid `DefaultWorkspaceId`.
3. Otherwise select the sole available active workspace.
4. If none are available, or several remain without a valid default, open setup for an explicit choice.

The selected workspace is resolved again to refresh its Tenant API address. Publish commands and file links use Connect's active workspace; they do not contain a workspace selector. Confirm the workspace in the status bar before acting on IDs or names.

If normal startup cannot establish a connection and setup is cancelled, Connect remains running and retries token restoration/remembered login and workspace selection once per minute. Successful reconnection closes open setup windows. This is a startup recovery loop, not an offline publish retry service.

---

## Commands

Connect accepts commands on its command line. The appropriate running User or Worker instance receives them, shows its window and processes them in order; if Connect is not running the command starts it. Everything is reported in the **Activity** log.

| Command | Purpose | Documented in |
|---|---|---|
| `--publish-entity --profile … --metadata … [--file …]` | Create or update one entity from metadata, optionally attaching a file | [Inventor BOM import](inventor-bom.md) |
| `--publish-drawing --profile … --metadata … [--file …]` | Same, for a drawing with its PDF | [Inventor BOM import](inventor-bom.md) |
| `--publish-children --profile … --metadata … --bom … [--update-latest-version]` | Upsert an Excel BOM as children of an existing entity | [Inventor BOM import](inventor-bom.md) |
| `--publish-model --key … --file …` | Attach a GLB as an existing entity's 3D model | [Inventor 3D model](inventor-3d-model.md) |
| `--setup` | Open setup when launching a fresh instance; use the UI when Connect is already running | — |
| `matstream://open?storedFileId=…` | Handled from the browser's *Open* link: download, check out and open a file natively | [Files & documents](../entities/files.md) |

### Executing user for API-key commands

For key-based command-line publishing, provide `--executing-user-email "engineer@example.com"`. Vault jobs supply the captured release identity automatically. The value is not read from an editable drawing Author field and is not entered in the connection dialog. A missing identity fails before tenant access. In User login mode, publishing uses the signed-in user; an explicitly supplied identity must match that user.

### File URI parameters

```text
matstream://open?storedFileId=123&fileName=part.ipt
matstream://open?storedFileId=123&fileName=part.ipt&mode=readonly
```

`storedFileId` is a required integer in the active workspace. `fileName` is the display filename (include the extension for Windows application association); URL-encode query values. Connect sanitizes characters invalid in Windows filenames. `mode=readonly` downloads without checkout, sets the local file's read-only attribute, and never checks it in. Omitting `mode` requests checkout for editing. A checkout conflict offers read-only opening. See [Files & documents](../entities/files.md#file-check-out-and-check-in-via-matstreamconnect).

### Publish outcomes and agent guidance

- Metadata must be a flat JSON object with string values. Supply a file path to avoid shell quoting errors. Invalid or unreadable metadata currently becomes an empty dictionary; inspect the import result rather than assuming parsing succeeded.
- Command flags use the exact spellings shown above. Missing required flags can cause the parser to ignore the command. Unknown flags are not a documented extension mechanism.
- `--update-latest-version` is applied only by the children publisher. It is not a supported way to change entity, drawing, or model version behavior.
- Entity/drawing publishing creates or updates metadata first, then separately uploads an existing optional file. A failed or missing attachment does not roll back the metadata publish. Drawing publishing logs a missing PDF warning; entity publishing skips a missing optional file.
- BOM publishing requires an existing Excel file and reports inserted/updated/error rows. Inspect warnings and row errors before reporting success.
- `--publish-model` attaches to the matching entity's latest version without creating an entity or version, and deletes the source GLB after successful upload. Use a temporary copy.
- The Queue is an in-memory, sequential work queue. Entries disappear shortly after processing. Its **Done** state is not proof of success: the runner can log a failure and return normally. Use Activity messages and the resulting MatStream data to verify the outcome. Commands are not persisted for restart or automatically retried after failure.
- `--setup` is handled on a fresh launch; the running instance's forwarded-argument handler accepts file URIs and publish commands, not `--setup`. Use **File → Login…** or tray **Change workspace…** when already running.

### Calling Connect from iLogic

The pattern every MatStream rule uses — find the executable via its per-user registry registration, then `Shell` it with quoted arguments:

```vb
Dim connectPath As String = FindMatStreamConnectExe()
If String.IsNullOrWhiteSpace(connectPath) Then Return

Dim args As String = "--publish-drawing" &
                     " --profile ""Inventor Model Item""" &
                     " --metadata """ & metaPath & """" &
                     " --file """ & pdfPath & """"
Shell("""" & connectPath & """ " & args)
```

```vb
Function FindMatStreamConnectExe() As String
    Dim shellObj As Object = CreateObject("WScript.Shell")
    Dim keys As String() = {"HKCU\Software\MatStream\MatStreamConnect\ExecutablePath", "HKCU\Software\Microsoft\Windows\CurrentVersion\Run\MatStreamConnect"}
    For Each key As String In keys
        Try
            Dim exePath As String = shellObj.RegRead(key).ToString().Trim(""""c)
            If System.IO.File.Exists(exePath) Then Return exePath
        Catch
        End Try
    Next
    MsgBox("Extract and launch MatStreamConnect first.", vbExclamation, "MatStream")
    Return ""
End Function
```

Inventor 2027 needs two habits in every rule — fully qualified `System.IO.…` names and the COM registry read above; see [Writing iLogic rules for Inventor 2027](inventor-3d-model.md#writing-ilogic-rules-for-inventor-2027).

---

## Supported workflows

| Workflow | Status |
|---|---|
| Publish an Inventor drawing with its PDF from iLogic | ✅ Supported |
| Publish a drawing's parts list as BOM children | ✅ Supported |
| Publish a part or assembly's 3D model from iLogic (`--publish-model`) | ✅ Supported — see [Inventor 3D model](inventor-3d-model.md) |
| Trigger publishes from any other automation via the command line | ✅ Supported |
| Open a stored file natively from the browser, check it back in on close | ✅ Supported — see [Files & documents](../entities/files.md) |

---

## Troubleshooting

**A rule reports *MatStreamConnect is not installed or has not been started at least once*:**
The `Run` registry entry is missing. Start Connect once (it registers itself), or turn *Open on Windows logon* on in Settings.

**Connect starts to the setup window every time:**
*Remember me* is off — that is by design. Tick it to stay signed in.

**Connect signs in to the wrong environment:**
A plain slug always means the hosted service. Paste the full workspace address to target another server.

**Log says *Import profile '…' not found*:**
The `--profile` argument does not match an Import Definition name in Configuration → Import Definitions.

**Log says the session expired / 401:**
Open the main window and log in again (**File → Login…**).

**Nothing happens after a rule runs:**
Open the main window — the **Activity** tab shows the command and its outcome. If it is empty, turn on **Settings → Debug mode** and check **File → Log Files…**.

---

## Browser connection detection

The User connection exposes a local status service on `http://127.0.0.1:38610/` (the separate Worker connection uses port `38611`) and, where supported, IPv6 loopback `::1` on the same port. The browser uses it to detect Connect and its active connection. The JSON response contains `app`, `loggedIn`, `userEmail`, `workspaceSlug`, `workspaceId`, and `workspaceName`. In User login mode, a status request also attempts to refresh an expired access token. In API-key mode, `loggedIn` indicates a configured key connection; `userEmail` is empty and there is no general bearer session. It does not prove that any particular user may publish.

Only the MatStream web app (`https://app.matstream.com`) and a web app running on the same computer (`localhost`) can read this status. Other websites are refused. There is nothing to configure.

This endpoint reports status; it does not publish or check files in. It starts in the normal application startup path; a fresh launch directly with a publish command does not start this service in the current implementation. If the browser cannot detect an otherwise running Connect, inspect the log for a port-binding error and try a normal restart. A successful status response does not prove that a specific checkout or publish succeeded.

## Known limitations and recovery guidance

- Checkout tracking is in memory. Restarting Connect does not restore the tray list or file-close watchers. Local files and server locks can remain; preserve local edits and inspect the server checkout before deciding how to recover. Do not promise automatic checkout recovery after restart.
- File-close detection tests whether the file can be opened with exclusive access, rather than monitoring an application's exit. An application that releases its file lock early can trigger check-in while still running. Save edits before closing and verify the resulting version.
- A read-only download is not tracked in the checkout tray and has no automatic check-in or cleanup watcher.
- Optional Inventor assets run after check-in. Check-in success does not prove that a preview or thumbnail was uploaded. Use `Preview3D` and `Thumbnail` log entries and inspect the target entity.
- On a rejected check-in (403/409), local edits are preserved; see [Recovery after a rejected check-in](../entities/files.md#recovery-after-a-rejected-check-in). Other failures leave the tracked checkout available for a manual retry.

## Integration diagnostics reference

The background application source is in `MatStreamConnect`. Important implementation entry points:

| Source file | Responsibility |
|---|---|
| `App.xaml.cs` | Startup, workspace selection, reconnect loop, URI and forwarded-command handling |
| `SetupWindow.xaml.cs`, `SettingsWindow.xaml.cs` | Connection setup/history and application settings |
| `Auth/AuthManager.cs`, `Config/TokenStorage.cs`, `Config/CredentialStorage.cs` | Authentication, refresh, and protected persistence |
| `Checkout/CheckoutManager.cs` | Download/open, lock watcher, check-in, recovery, derived Inventor assets |
| `Inventor/InventorGlbExporter.cs`, `Inventor/InventorThumbnailExtractor.cs` | Inventor COM export and embedded thumbnail extraction |
| `Publishing/PublishArgs.cs`, `PublishRunner.cs`, `PublishQueue.cs` | Command contract, publish results, sequential queue |
| `Api/MatStreamApiClient.cs` | Core/Tenant API calls |
| `Tray/TrayManager.cs`, `MainWindow.xaml.cs`, `LocalStatusServer.cs` | Desktop controls and browser status |

Tenant routes below are relative to `/api/wid/{workspaceId}` on the resolved Tenant API and require the signed-in bearer token:

| Method | Route | Purpose |
|---|---|---|
| POST | `documents/stored-files/{storedFileId}/checkout` | Lock for editing; includes workstation name |
| GET | `documents/stored-files/{storedFileId}/content` | Download bytes |
| POST | `documents/stored-files/{storedFileId}/checkin` | Multipart file upload and file timestamps; returns entity, version, and stored file IDs |
| POST | `documents/stored-files/{storedFileId}/undo-checkout` | Release checkout |
| POST | `imports/publish` | Multipart Request JSON, plus Excel File for children; children can add `?updateLatestVersion=true` |
| POST | `documents/entities/{entityId}/assets/Viewer3D` | Upload GLB; optional `entityVerId` query targets the check-in version |
| POST | `documents/entities/{documentEntityId}/inventor-thumbnail` | Multipart `File`, `PropertyDefId`, `EntityVerId`, and `Target` |

Connect acts with the user's permissions. A configured profile, property ID, or running desktop process does not bypass API grants, checkout ownership, or lifecycle restrictions.

## Related

- [Inventor BOM import](inventor-bom.md) — the drawing and BOM rules
- [Inventor 3D model](inventor-3d-model.md) — the 3D model rule
- [Import Definitions](../features/import-definitions.md) — what each publish profile does
- [Files & documents](../entities/files.md) — opening and checking in files through Connect

### Balanced 3D size target

In **Inventor Model Item > model previews**, administrators can select **Balanced** and set **Balanced target size (MB)**. The default target is **10 MB** (1 MB = 1,000,000 bytes); set it to **0** to disable the size target. Full quality keeps the original export. Existing profile settings and customizations are retained when setup is rerun.

Balanced starts with its normal reduction and, when necessary, progressively reduces detail toward the file size target. Each attempt starts from the original GLB and retains the same geometric deviation limit (approximately 0.1% of each mesh's extent). Every component, placement and material is retained. Files larger than the target are processed even if below the configured optimization threshold. A triangle count is also a goal, subject to these protections.

If the target cannot be reached within the quality limit, Connect uploads the smallest acceptable result and returns a warning containing the target and actual size. Unsupported GLB features retain the original file with a warning when it exceeds the target. The publication receipt includes target bytes, whether the target was reached, actual bytes and component counts. The source CAD/export, BOM and drawing PDFs are unchanged.

### Vault publishing settings

**Tools > MatStream > iLogic rules** contains only the drawing and model iLogic rule paths. Test the same rules in desktop Inventor before using them in Job Processor. The model rule uses `ModelImportProfileName()` (Inventor Model Item). The drawing rule uses `DrawingProfileForDocument()` (Inventor Drawing) and `BomImportProfileName()` (Inventor Parts List); lookup rules, mappings, classification and automations remain editable in those workspace profiles.

Publishing always uses iLogic and is never validation-only. Attributed manual publishing of checked-in files before release is always allowed; automatic lifecycle jobs still require a released, consumable iteration. Legacy worker switches and profile overrides are ignored. Connect is discovered from its installation and supplies the active workspace and API key. Operational source identity and retry receipts are retained internally.

Release account capture automatically follows configured lifecycle Custom Job Types, including multiple release transitions. Configure `MatStream.PublishReleasedDrawing` and `MatStream.PublishReleasedModel` using Vault's normal lifecycle administration. The **Release account status** window is informational: there are no client-side enable switches or transition selectors. Vault creates the jobs and the extension records the signed-in MatStream Connect user for permission checks. No existing lifecycle Custom Job Types are removed or rewritten.
