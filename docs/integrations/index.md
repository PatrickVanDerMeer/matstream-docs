# Integrations

Connect the applications you already use to MatStream. These guides explain what to install, which computer to install it on, how to configure the connection, and how to check the first result.

## Available integrations

### Autodesk Inventor / Vault

Publish parts and assemblies, drawing PDFs and drawing parts lists to MatStream. Start from your own Inventor workstation, then use the same tested iLogic rules with Vault Job Processor if you want publishing from Vault.

[Open the shared setup and integration guides](inventor/index.md)

### AutoCAD drawings

Create a drawing PDF and metadata JSON with **MatStream_PublishDrawing.lsp**. Use **MATSTREAMCHECK** to choose a local save location and obtain the JSON template for **Profile → Source metadata** before reviewing the import profile.

[Open the AutoCAD drawing guide](autocad.md)

## Word and Excel

Publish a document or workbook as a PDF with the **MatStreamPublish** macro.

[Open the Word and Excel guide](office.md)

## Shared background application


[MatStream Connect](matstream-connect.md) connects local Windows applications and browser file actions to your MatStream workspace. It runs in the background on Windows and is accessed through the system tray. It is also used by the Inventor integration. Install it on each computer that needs to communicate with MatStream.

With Connect, you can open a file from MatStream for editing: the file is downloaded, checked out in MatStream and opened in your default Windows application. Edit and save it, then close the file. When the application releases it, Connect automatically uploads the changes and checks the file back into MatStream.

[See the file-editing steps](matstream-connect.md#edit-a-file-from-matstream).

## How to use these guides

1. Open the integration and choose the application and workflow you want to use.
2. Follow its installation table: user workstations and job-processing computers have different roles.
3. Complete the connection settings and try the first action.
4. Check the result in MatStream before enabling an automatic workflow.

Start with the [shared MatStream configuration, downloads and installation](inventor/index.md), then follow [Autodesk Inventor](inventor/desktop-publishing.md), [Autodesk Job Server](inventor/job-server.md) and [Autodesk Vault](inventor/vault-client.md) as needed. For a complete business process after importing engineering data, see [Work Flows](../workflows/index.md).
