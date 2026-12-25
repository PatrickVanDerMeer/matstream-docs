# MatStream Connect

MatStream Connect runs in the background on Windows and is accessed through the system tray. It connects MatStream files to the applications installed on your computer: download and check out a file, open it in the default Windows application, edit it, then upload and check it back into MatStream. It also supports publishing from applications such as Inventor.

For Inventor rules and Vault setup, follow the [Inventor integration guide](inventor/index.md).

## Edit a file from MatStream

Use **User login** in Connect for this workflow.

1. In MatStream, click the file attachment's **Open** link and allow the browser to open MatStream Connect if prompted.
2. Connect downloads a local copy, checks the file out in MatStream and opens it in your default Windows application for that file type, such as Word, Excel or a CAD application.
3. Edit the file and **save** your changes in that application.
4. Close the file. When the application releases the local file, Connect automatically uploads the changed copy and checks it back into MatStream as a new file version.
5. Refresh the file in MatStream and check the result.

Leave Connect running until check-in finishes. If the file was not changed, Connect undoes the checkout instead of creating another version. Automatic handling detects whether the application is holding the file open; you can also select the file in Connect's tray menu and choose **Check in…** manually.

See [file check-out and check-in](../entities/files.md#file-check-out-and-check-in-via-matstreamconnect) for details and recovery after a failed upload.

<!-- Media: connect-edit-file; show Open in MatStream, editing in Windows, and the checked-in result. -->

## Installation

[Download MatStream Connect for Windows x64](https://github.com/PatrickVanDerMeer/matstream-docs/releases/latest/download/MatStreamConnect.zip)

This portable build includes separate User and Worker API key connections, MatStream user capture for Vault, and shared Inventor/Vault publishing support.

1. Extract **the entire ZIP** to a permanent folder you can write to. Recommended: `%LOCALAPPDATA%\Programs\MatStream Connect`.
2. Run **MatStream Connect.exe**. Keep the other files and folders beside it.
3. Complete login below, then confirm the workspace displayed in Connect.
4. Leave Connect running in the background while a browser action or integration needs it. Use its system-tray icon to open the Activity window or login/settings when needed.

No separate .NET installation or administrator rights are required for this portable application. Windows startup is optional; you do not need to enable it for Inventor rule discovery.

| Where do I install it? | Which account runs it? |
|---|---|
| Your workstation, for browser actions or Windows applications | Your Windows account; normally use **User login**. |
| The computer running Vault Job Processor | The Windows account that runs Job Processor; use **API key login** for jobs. |

Use one stable installation per Windows account. The **User** and **Worker** connections run separately from that same executable, with separate saved settings and credentials. A computer can run both at once. Use the tray menu or login-window button to open the other connection. Connect does not need to run on the Vault server unless that server also runs Job Processor.

<!-- Media: connect-install-folder; show the complete extracted folder and executable. -->

## Setup window

Enter your MatStream workspace address, for example `https://app.matstream.com/w/<your-workspace>`, then select a login tab.

| Tab | Enter | Use it for |
|---|---|---|
| **User login** | Your own MatStream login, or Microsoft/Google sign-in | Interactive work, browser file actions and the first Inventor desktop test. |
| **API key login** | Workspace Client ID and Client secret | Trusted integrations such as Vault Job Processor. The integration supplies the executing user for each request. |

### User login

1. Select **User login** and sign into your MatStream account.
2. Optionally select **Remember me** to restore the connection after restarting Connect.
3. Check that Connect shows the intended workspace.

Your normal workspace permissions apply to opening, changing and publishing files.

### API-key connection and publishing

1. Open the separate **Worker API key connection** from the tray or login window, or start `MatStreamConnect.exe --worker`. A workspace administrator creates an [API key in MatStream Manage](../admin/api-keys.md).
2. On **API key login**, enter its **Client ID** and one-time **Client secret**, then connect.
3. Use **Remember me** if the integration should reconnect after restart. The saved key is encrypted for the current Windows user.

There is no Bound User or Executing user email field on this login tab. The key identifies the workspace; the integration provides the initiating user's email with the publication. MatStream checks that user's account and normal publishing permissions. The key does not give them extra permissions or substitute the key creator's identity.

For new Vault jobs, the user ID and email come from **MatStream Connect User login on the submitting/releasing computer**, not the Autodesk account. The worker uses its separate API key connection and applies the captured user’s permissions. Follow the [Autodesk Vault Integration Workflow](inventor/vault-client.md) to configure client account capture and job submission.

<!-- Media: connect-login-tabs; use example values and keep API secrets masked. -->

### Workspace addresses

Use the complete workspace address from your browser. For local development, use the explicit localhost address rather than only a workspace slug. Check the selected workspace before publishing: integrations use the active Connect destination.

## System tray and Activity window

Open Connect from its system-tray icon when you want to view its Activity log, change settings or sign in. The Activity log shows progress and errors. Refresh the relevant MatStream record after a completed publication to inspect its files and data.

Closing the window can leave Connect running in the Windows notification area. Use its tray icon to reopen it, or **File → Exit** / the tray exit command to stop it completely.

In **Settings → Application settings**, you can enable **Open on Windows logon** or diagnostic logging. Inventor-specific preview options are explained in the [advanced reference](matstream-connect-reference.md#application-settings-and-inventor-thumbnails).

## Updates

Connect updates itself. It looks for a new version shortly after starting and then every four hours. Choose how under **Settings → Application settings → Updates**:

| Choice | What happens |
|---|---|
| **Install automatically** (default) | Connect downloads the new version and restarts when its windows are closed and it is idle. Otherwise it installs the next time Connect starts. |
| **Ask me first** | Connect shows a notification and an **Update** item in the tray menu. |
| **Off** | Nothing happens until you click **Check now**. |

Connect does not restart while it is publishing or while you have files checked out. It also does not restart by itself when **Remember me** is off, or on a computer with an API key connection, such as a Job Processor computer. There the new version installs the next time Connect starts, or when you choose **Restart to update** in the tray menu.

Your settings and saved credentials are kept in your Windows profile, so an update does not change them. **Log out** retains a remembered API key; **Forget saved API key** explicitly removes it. A lost secret cannot be displayed again: create a replacement key in Manage.

### Replacing a version without automatic updates

Do this once for a copy that has no **Updates** section in its settings.

1. Exit Connect completely.
2. Extract the new ZIP into a new, empty folder.
3. Run **MatStream Connect.exe** from that folder and check the restored workspace and login. Connect copies an existing API key connection from the old folder.
4. When everything works, delete the old folder.

## Moving folders

Launch Connect once after moving its folder so browser links and desktop tools discover its new location. Do not keep a separate older Connect build for Job Processor. Do not store your own files in the Connect folder: an update replaces its contents.

## If something does not work

| Symptom | Check |
|---|---|
| The browser says Connect is unavailable | Start Connect under your Windows account and check its tray icon. |
| Wrong workspace receives a publication | Check the active workspace in Connect before submitting another job. |
| API key login is rejected | Check the key belongs to that workspace, remains enabled and has the correct secret. |
| Login works, but publishing is denied | Check the executing user's workspace access and permissions; an API key does not bypass them. |
| Inventor cannot find Connect | Run Connect once from its permanent installation folder. |
| Vault job stays pending or fails | Follow the [Vault Client checks](inventor/vault-client.md#if-a-job-does-not-finish) and inspect the job result and Connect Activity. |

## Integration setup and reference

- [Word and Excel — publish a PDF with a macro](office.md)
- [AutoCAD — create a PDF and source metadata JSON](autocad.md)
- [Inventor — choose desktop or Vault publishing](inventor/index.md)
- [Advanced commands, connection storage and preview settings](matstream-connect-reference.md)
- [Working with files in MatStream](../entities/files.md)

<!-- Legacy section anchors retained for existing external help links. -->
<span id="application-settings-and-inventor-thumbnails"></span>
<span id="calling-connect-from-ilogic"></span>
<span id="latest-previews-from-model-publishing"></span>
<span id="balanced-3d-size-target"></span>
<span id="vault-publishing-settings"></span>
<span id="configuration-file"></span>
<span id="commands"></span>
<span id="desktop-and-job-processor-installation"></span>
<span id="troubleshooting"></span>
<span id="browser-connection-detection"></span>

<span id="main-window-and-tray"></span>
