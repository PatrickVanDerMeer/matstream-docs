# Autodesk Vault

Publish checked-in Inventor models and drawings from **Vault Professional** to MatStream. You can publish manually or let a lifecycle change create a publishing job automatically.

Both methods use Job Processor. Have your administrator complete [Autodesk Job Server setup](job-server.md) first. For Vault Basic, [publish directly from Inventor](desktop-publishing.md).

<span id="4-install-matstream-connect-and-the-vault-client-extension"></span>
<span id="3-install-matstream-connect-and-the-vault-client-extension"></span>
<span id="3-install-the-vault-client-extension"></span>

## 1. Install the extension

On each computer used to publish or release files from Vault:

1. [Download the Vault extension package](../inventor-downloads.md#vault-extension-and-worker-packages) for your Vault Client year and extract it.
2. Close Vault Client.
3. Follow the package's **README** to run its installer for the **Client** component: `./Install.ps1 -Component Client`.
4. Restart Vault Client and check that **Tools → MatStream** contains **Publish (job processor)**.
5. Start **MatStream Connect** under the same Windows account as Vault Client. Select **User login**, sign in with your MatStream account and keep Connect running.

The Job Processor uses its API key to publish on behalf of the MatStream user who submits or releases the files.

[More help with installation and Vault permissions](vault-client-reference.md)

<span id="6-publish-manually"></span>
<span id="5-publish-manually"></span>
<span id="5-sign-into-matstream-connect"></span>
<span id="4-sign-into-matstream-connect"></span>

## 2. Publish manually

1. Check your model or drawing into Vault, including its required references.
2. In Vault Client, select the file or files you want to publish.
3. Right-click the selection and choose **MatStream → Publish (job processor)**.
4. Open **Tools → Job Queue…** to follow the job's progress.
5. When the job completes, open **Library** in MatStream and check the published items.

[![Right-click a file in Vault Client and choose MatStream → Publish (job processor)](../../images/vault-integration/08-right-click-publish.png)](../../images/vault-integration/08-right-click-publish.png)

Models publish their information and enabled thumbnail/3D previews. Drawings publish a PDF and their parts list as the referenced model's BOM.

You can publish checked-in Work in Progress files manually. Publishing does not change their state in Vault.

<span id="7-add-the-standard-lifecycle-custom-job-types"></span>
<span id="6-add-the-standard-lifecycle-custom-job-types"></span>
<span id="6-automatically-publish-on-release"></span>

## 3. Publish on a lifecycle change

A Vault administrator sets this up once for each lifecycle transition that should publish to MatStream, for example a transition to **Released**.

1. In Vault Client, open **Tools → Administration → Vault Settings → Behaviors → Lifecycles**.
2. Edit the lifecycle used by your models or drawings.
3. Edit the transition that should trigger publishing.
4. On **Custom Job Types**, click **Add…** and enter the appropriate name below.
5. Save the transition, lifecycle and Vault Settings dialogs. Repeat for other transitions that should publish.

| Files being published | Custom Job Type to enter |
|---|---|
| Parts and assemblies (`.ipt`, `.iam`) | `MatStream.PublishReleasedModel` |
| Drawings (`.idw`) | `MatStream.PublishReleasedDrawing` |

[![Add the model publishing job to a lifecycle transition](../../images/vault-integration/09-model-release-transition.png)](../../images/vault-integration/09-model-release-transition.png)

[![Add the drawing publishing job to a lifecycle transition](../../images/vault-integration/10-drawing-release-transition.png)](../../images/vault-integration/10-drawing-release-transition.png)

The screenshots show example lifecycles. Use your company's own lifecycle names and approval route.

<span id="8-release-one-model-and-one-drawing"></span>
<span id="7-release-one-model-and-one-drawing"></span>

### Test the lifecycle change

1. Keep Connect signed in with **User login** on the computer where you change the state.
2. Check in a model or drawing and move it through the configured transition.
3. Check **Tools → Job Queue…** for the publishing job.
4. Once it completes, check the result in MatStream.

## If a job does not finish

Read the job's result in **Job Queue**. Check that Job Processor and Connect are running, and that the submitting user has permission to publish to the destination MatStream workspace.

[More help with publishing errors](vault-client-reference.md#if-a-job-does-not-finish)

## Try the sample files

[Use the Inventor CAD sample](vault-client-reference.md#try-the-inventor-cad-sample) to test these steps with example models and drawings.
