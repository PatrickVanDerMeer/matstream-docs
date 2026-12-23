# Autodesk Job Server Integration Workflow

Configure queued publishing before publishing from Vault Client. Both **manual publishing** and **automatic publishing on a lifecycle change** use this setup.

Job Processor runs the shared iLogic rules with Inventor Server. MatStream Connect sends their output to its connected workspace using a **workspace API key**. Each job carries the submitting or releasing user's MatStream identity.

After this setup, continue with the [Autodesk Vault Integration Workflow](vault-client.md) to check in files, connect the submitting user and publish.

## Before you start

Complete the [shared MatStream setup](index.md) first. It covers the workspace wizard, downloads, Connect installation and shared iLogic files.

Use a working **Vault Professional** environment with Job Server enabled and a computer with the matching **Job Processor and Inventor Server** installed. Job Processor and MatStream Connect run under the same Windows user. Connect only needs to run on the Vault server if that computer also runs Job Processor.

Choose the extension package for the **Job Processor version**, which can differ from the Vault Client version on another computer. The [downloads and compatibility table](../inventor-downloads.md#vault-extension-and-worker-packages) lists the available builds: workers are included for **2026.4+ and 2027**. The 2025 download contains the client extension only.

<span id="2-install-the-job-processor-extension"></span>

## 1. Install the Job Processor extension

On the computer that runs Job Processor:

1. [Download the matching Vault extension package](../inventor-downloads.md#vault-extension-and-worker-packages) and extract it.
2. Read its **README.md** and install the required runtime listed for that version.
3. Close Vault Client, Job Processor and the MatStream publishing settings/host.
4. Open PowerShell as administrator in the extracted package folder and run:

    ```powershell
    ./Install.ps1 -Component Worker
    ```

The installer installs the MatStream worker, publishing host, rule-settings application and client extension. It checks the Vault year and file checksums, backs up existing component folders and retains saved settings. It does not submit jobs or start processing.

The worker extension is installed in:

```text
C:\ProgramData\Autodesk\Vault <Version>\Extensions\MatStream.Vault.PublishingWorker
```

The worker DLL includes the Job Processor year, for example **MatStream.Vault.PublishingWorker.2027.dll**. Its matching registration file loads that DLL. The Custom Job Types remain **MatStream.PublishReleasedModel** and **MatStream.PublishReleasedDrawing**, without a year, so lifecycle configurations stay the same.

Keep the package's supporting files together. Every version package also includes source files and build instructions.

<span id="open-the-worker-connection"></span>

## 2. Open Connect on the job-processing computer

Under the Windows account running Job Processor, open the installed Connect application. Open **Connections** and select **API key login**. Both login tabs are in the same window; no separate Worker application is needed.

Leave this connection running in the system tray while Job Processor processes MatStream jobs.

<span id="4-create-a-workspace-api-key-and-connect"></span>

## 3. Create a workspace API key and connect

1. In <a href="https://manage.matstream.com" target="_blank" rel="noopener noreferrer" title="Opens in a new tab">MatStream Manage</a>, select the destination workspace and open **API Keys**.

[![API Keys tab beside User Licenses in MatStream Manage, with the + New API Key button](../../images/vault-integration/05-manage-api-keys-location.png)](../../images/vault-integration/05-manage-api-keys-location.png)

The **API Keys** tab is beside **User Licenses** in the selected workspace's panel. Click **+ New API Key**, enter a name such as **Vault publishing**, optionally set an expiry, and click **Create**.

[![Create a workspace API key in MatStream Manage](../../images/vault-integration/03-manage-new-api-key.png)](../../images/vault-integration/03-manage-new-api-key.png)

After creation, Manage displays the **Client ID** and the one-time **Client secret**. Copy both into the **API key login** tab in Connect:

1. Enter the complete destination workspace address, for example `https://app.matstream.com/w/<your-workspace>`.
2. Select **API key login**, paste the **Client ID** into **Client ID**, and paste the **Client secret** into **Client secret**.
3. Select **Remember API key for Job Processor**, then **Connect API key**. Check that Connect displays the intended workspace and a connected status.

[![MatStream Connect Worker API key login: enter the workspace, Client ID and Client secret](../../images/vault-integration/04-connect-worker-api-key.png)](../../images/vault-integration/04-connect-worker-api-key.png)

The screenshots show the creation form and an earlier version of the API key login fields. The current Connect window contains both login tabs. Credentials are left blank in the login picture; use the values from your own workspace key. The example uses a local workspace address; enter your own destination workspace.

!!! info "Keep the secret when you create the key"
    The secret is displayed only once. Remembered credentials are encrypted for the Windows user running Connect. If the secret is lost, create a replacement key and update Connect; it cannot be recovered from MatStream Manage.

No Bound User or executing-user email is entered in the API key login. The key belongs to its workspace. Each job carries the identity captured from **MatStream Connect User login on the submitting/releasing computer**. MatStream checks that user's workspace access and publishing permissions; the key does not grant additional permissions.

One Connect application can retain both credentials independently. Use **User login** for manual publishing from Inventor and Vault Client identity capture. Queued Job Processor publishing uses **API key login**, with the submitting or releasing user captured in each job. Signing out of User login does not remove the API key. Select **Remember API key for Job Processor** to restore it after restarting Connect.

Changing the Worker's connected workspace changes the destination for subsequent jobs. Check the destination before resuming the queue. See [API key management](../../admin/api-keys.md) for rotation, revocation and deletion.

<span id="select-the-ilogic-rules"></span>

## 4. Select the iLogic rules

Use the permanent rule folder prepared in the shared setup.

1. On this computer, open **Tools → MatStream → iLogic rules…** in Vault Client. Alternatively, start the installed settings application:

    ```text
    C:\ProgramData\MatStream\VaultPublishing\Setup\MatStream.Vault.PublishingSetup.exe
    ```

2. Select **MatStream_PublishDrawing.iLogicVb** for **Drawing iLogic rule**.
3. Select **MatStream_PublishModel.iLogicVb** for **Model iLogic rule**, then save.

[![Select the drawing and model iLogic rule paths](../../images/vault-integration/02-ilogic-rules.png)](../../images/vault-integration/02-ilogic-rules.png)

The screenshot shows the paths on our example computer. Select your own installed copies. The two paths are the only publishing options in this settings window. The model rule uses **Inventor Model Item**. The drawing rule uses **Inventor Drawing** for the PDF and **Inventor Parts List** for the parent and BOM. Workspace lookup rules, mappings and automations are maintained in those Import Profiles. Connect supplies the destination and authentication.

These are the same rules used for [direct publishing from Inventor](desktop-publishing.md). You can run them interactively in Inventor before using them on Job Processor. Keep supporting rules together when updating or copying them to another computer.

<span id="6-start-job-processor"></span>

## 5. Start Job Processor

1. Start Job Processor and sign into the intended Vault.
2. Check that its Vault account can read and download the models, drawings and their referenced files.
3. Open **Administration → Job Types…** in Job Processor. Check that **MatStream.PublishReleasedModel** and **MatStream.PublishReleasedDrawing** are listed and their checkboxes are selected. If they are missing, close Job Processor, check the matching extension installation and restart it.
4. Check that the Worker API key connection is connected to the destination workspace, then resume Job Processor when ready to process queued work.

[![Open Administration → Job Types in Job Processor](../../images/vault-integration/06-job-processor-job-types-menu.png)](../../images/vault-integration/06-job-processor-job-types-menu.png)

The **Job Types** window lists the handlers this Job Processor can process. Both publishing handlers are enabled in the example below:

[![Job Processor Job Types showing MatStream.PublishReleasedDrawing and MatStream.PublishReleasedModel checked](../../images/vault-integration/07-job-processor-supported-types.png)](../../images/vault-integration/07-job-processor-supported-types.png)

The example also lists older MatStream sync/export handlers. Use **MatStream.PublishReleasedModel** and **MatStream.PublishReleasedDrawing** for the publishing routes in this workflow.

If your Vault also queues property-synchronization jobs, configure the account's access to perform those updates in the applicable lifecycle states. That is separate from MatStream workspace permissions.

<span id="7-continue-with-vault-publishing"></span>

## 6. Continue with Vault publishing

Follow the [Autodesk Vault Integration Workflow](vault-client.md) to install the client extension, sign into **MatStream Connect User login**, check in the Inventor CAD sample files and choose either publishing route:

- **Manual:** select checked-in files and choose **MatStream → Publish (job processor)**. Work in Progress files can also be published.
- **Automatic:** add the standard custom job types to the chosen lifecycle transitions.

Both routes use the configured Job Processor, rules and Worker connection. No API key is required in the submitting user's Connect connection.

After a job completes, inspect its result in Vault's Job Queue and the corresponding item in MatStream. A model publication updates its metadata and enabled previews. A drawing publication attaches its PDF to the referenced model item and imports its parts-list BOM, including positions, quantities and units.

## If a job does not finish

| Symptom | Check |
|---|---|
| Job remains pending | Job Processor is running, signed into the correct Vault, resumed and supports the job type. |
| Connect is unavailable | The Worker connection runs under the same Windows user as Job Processor. |
| API key login is rejected | The key belongs to the selected workspace, is enabled, has not expired and uses the correct secret. |
| Captured user is missing | The submitting/releasing computer has Connect signed in using **User login**, and the Vault user has the capture permissions described in the client workflow. |
| Publishing is denied | The captured user has access and the required publishing permissions in the destination workspace. |
| Rule or profile is not found | Both configured rule paths exist, supporting rules remain beside them, and the profile names in the rules match the workspace. |
| Files or dependencies cannot be downloaded | The Job Processor Vault account can read and download the exact checked-in file versions and their references. |

Inspect the job's result text and MatStream Connect's Activity log for the specific failure before retrying.
