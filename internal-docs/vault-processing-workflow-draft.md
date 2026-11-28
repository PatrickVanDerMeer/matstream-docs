# Deferred Vault processing setup

Saved from the Vault Client workflow for the separate Job Processor guide. This is not published navigation or a finished workflow.

## 6. Connect Job Processor to MatStream

This connection is configured on the **Job Processor computer** for both manually submitted jobs and jobs created by a lifecycle change. Job Processor runs the iLogic rules, and MatStream Connect publishes their output through the destination workspace's API key.

### Connect with the workspace API key

1. In [MatStream Manage](https://manage.matstream.com), create a [workspace API key](../../admin/api-keys.md) for the intended destination. Copy its Client ID and one-time secret securely.
2. Under the Windows account that runs Job Processor, [install and start MatStream Connect](../../integrations/matstream-connect.md#installation).
3. Enter the workspace address, choose **API key login**, enter the Client ID and secret, and connect. Select **Remember me** if it should reconnect after restart.
4. Verify the connected workspace and leave Connect running in the system tray while Job Processor works.

The workspace API key authenticates the connection. Each job supplies the Autodesk email captured by Vault Client, and MatStream applies the matching user's permissions. The API key allows this without storing that user's MatStream password and does not grant additional publishing permissions.

Changing Connect's active workspace changes the destination for subsequent publications. Check it before resuming the queue.

### Select the drawing and model rules

1. Copy all [shared iLogic rule files](../../integrations/inventor-downloads.md#2-shared-ilogic-rules) into a permanent folder accessible to the Job Processor Windows account.
2. On that computer, open **Tools → MatStream → iLogic rules…**.
3. Select **MatStream_PublishDrawing.iLogicVb** for **Drawing iLogic rule**.
4. Select **MatStream_PublishModel.iLogicVb** for **Model iLogic rule**, then save.

[![The worker settings contain only the drawing and model rule paths](../../images/vault-integration/02-ilogic-rules.png)](../../images/vault-integration/02-ilogic-rules.png)

The screenshot shows this test computer's paths. Choose your own installed copies. The rules select **Inventor Model Item** and **Inventor Parts List**; profile names are configured inside the rules. Connect supplies the workspace and authentication. There is no validation-only switch: a publishing job updates MatStream.

