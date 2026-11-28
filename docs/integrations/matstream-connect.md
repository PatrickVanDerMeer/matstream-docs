# MatStream Connect

MatStream Connect is the Windows companion application for MatStream. It supports browser file opening, check-out/check-in and publishing from desktop tools. **It is a general MatStream application; Inventor is one integration that uses it.**

For Inventor rules and Vault setup, follow the [Inventor integration guide](inventor/index.md).

## Installation

[Download MatStream Connect for Windows x64 — integration build 2026-11-28 (72.3 MB)](../downloads/MatStreamConnect-2026-11-28.zip)

[Download the SHA-256 checksum](../downloads/MatStreamConnect-2026-11-28.zip.sha256)

This portable build includes workspace API-key login and the shared Inventor/Vault publishing support described in these guides. The [older GitHub 1.4.0 release](https://github.com/PatrickVanDerMeer/matstream-docs/releases/tag/connect-v1.4.0) predates those updates; use the download above for this setup.

1. Extract **the entire ZIP** to a permanent folder you can write to. Recommended: `%LOCALAPPDATA%\Programs\MatStream Connect`.
2. Run **MatStreamConnect.exe**. Keep its supporting files and **Assets** folder beside it.
3. Complete login below, then confirm the workspace displayed in Connect.
4. Keep Connect running while a browser action or integration needs it. You can close its window and use its tray icon.

No separate .NET installation or administrator rights are required for this portable application. Windows startup is optional; you do not need to enable it for Inventor rule discovery.

| Where do I install it? | Which account runs it? |
|---|---|
| Your workstation, for browser actions or desktop tools | Your Windows account; normally use **User login**. |
| The computer running Vault Job Processor | The Windows account that runs Job Processor; use **API key login** for jobs. |

Use one stable installation per Windows account. A computer can have both roles; the integration must use the active login mode and workspace appropriate for its task. Connect does not need to run on the Vault server unless that server also runs Job Processor.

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

1. A workspace administrator creates an [API key in MatStream Manage](../admin/api-keys.md).
2. On **API key login**, enter its **Client ID** and one-time **Client secret**, then connect.
3. Use **Remember me** if the integration should reconnect after restart. The saved key is encrypted for the current Windows user.

There is no Bound User or Executing user email field on this login tab. The key identifies the workspace; the integration provides the initiating user's email with the publication. MatStream checks that user's account and normal publishing permissions. The key does not give them extra permissions or substitute the key creator's identity.

For Vault jobs, the email comes from the Autodesk account signed into the submitting/releasing Vault Client. Follow the [Vault setup guide](inventor/vault-publishing.md) to configure capture and the worker.

<!-- Media: connect-login-tabs; use example values and keep API secrets masked. -->

### Workspace addresses

Use the complete workspace address from your browser. For local development, use the explicit localhost address rather than only a workspace slug. Check the selected workspace before publishing: integrations use the active Connect destination.

## Main window and tray

Connect's Activity log shows progress and errors. Refresh the relevant MatStream record after a completed publication to inspect its files and data.

Closing the window can leave Connect running in the Windows notification area. Use its tray icon to reopen it, or **File → Exit** / the tray exit command to stop it completely.

In **Settings → Application settings**, you can enable **Open on Windows logon** or diagnostic logging. Inventor-specific preview options are explained in the [advanced reference](matstream-connect-reference.md#application-settings-and-inventor-thumbnails).

## Updates and moving folders

1. Exit Connect completely.
2. Extract the new application files over the same installation folder.
3. Preserve your existing **MatStreamConnect.json** connection settings.
4. Start Connect again and check the restored workspace/login.

Saved credentials remain protected in your Windows profile. **Log out** retains a remembered API key; **Forget saved API key** explicitly removes it. A lost secret cannot be displayed again: create a replacement key in Manage.

Launch Connect once after moving its folder so browser links and desktop tools discover its new executable location. Do not keep a separate older Connect build for Job Processor.

## If something does not work

| Symptom | Check |
|---|---|
| The browser says Connect is unavailable | Start Connect under your Windows account and check its tray icon. |
| Wrong workspace receives a publication | Check the active workspace in Connect before submitting another job. |
| API key login is rejected | Check the key belongs to that workspace, remains enabled and has the correct secret. |
| Login works, but publishing is denied | Check the executing user's workspace access and permissions; an API key does not bypass them. |
| Inventor cannot find Connect | Run Connect once from its permanent installation folder. |
| Vault job stays pending or fails | Follow the [Job Processor checks](inventor/vault-publishing.md#7-verify-the-first-release) and inspect the job result and Connect Activity. |

## Integration setup and reference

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
