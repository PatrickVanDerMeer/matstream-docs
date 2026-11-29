# Vault version compatibility

Start with the [Autodesk Job Server Integration Workflow](job-server.md) to install the worker, select the iLogic rules and connect using a workspace API key. Then follow the [Autodesk Vault Integration Workflow](vault-client.md) for client setup and publishing.

The workflow starts with an existing, working Vault: categories, category-assignment rules, working folders, Inventor project mappings and the normal approval process are already configured. It then adds the MatStream components and explains both publishing routes: manual publishing and automatic publishing through standard lifecycle Custom Job Types.

## Editions and components

Vault Professional provides the Job Server / Job Processor route described in the workflow. Vault Basic users should follow the [Autodesk Inventor Integration Workflow](desktop-publishing.md).

Job Server is the Vault queue. Job Processor is the Windows application that performs the work, using the matching MatStream worker, Inventor Server and the tested iLogic rules. Connect runs under the Job Processor Windows account.

## Match the installed versions

The current illustrated environment uses Inventor 2025.5, Vault Professional 2027 and Job Processor 2027. Downloads include client extensions for Vault 2025, 2026.4+ and 2027, plus publishing workers for 2026.4+ and 2027. The 2026 package is compiled and checked in isolation against the installed 2026.4 SDK/client; a live 2026 publishing run is not claimed. Check the [Vault package availability](../inventor-downloads.md#vault-extension-and-worker-packages) and use packages matching your actual Vault Client and Job Processor versions.

The public Connect, iLogic and CAD ZIP files do not install Vault extensions. Use extensions built for your installed Vault version.

See Autodesk's <a href="https://help.autodesk.com/cloudhelp/2026/ENU/Vault-Admin/files/GUID-DAE28A42-45C3-4501-9BF2-78EE2F42808D.htm" target="_blank" rel="noopener noreferrer" title="Opens in a new tab">Job Processor overview</a> and <a href="https://help.autodesk.com/cloudhelp/2026/ENU/Vault-Admin/files/GUID-41C25A0B-81DC-4E5B-B98B-3EA7B280CD97.htm" target="_blank" rel="noopener noreferrer" title="Opens in a new tab">Job Server administration</a>. For Vault Basic's extension limitation, see the <a href="https://forums.autodesk.com/t5/vault-forum/vault-2023-missing-quot-autodesk-connectivity-explorer/td-p/14042768" target="_blank" rel="noopener noreferrer" title="Opens in a new tab">Autodesk Support discussion</a>.

## Continue with the workflow

- [Copy the sample into the Vault working folder and check it in](vault-client.md#2-copy-the-sample-into-the-vault-working-folder).
- [Check the Vault prerequisites](vault-client.md#3-check-the-vault-prerequisites).
- [Install the client extension](vault-client.md#4-install-matstream-connect-and-the-vault-client-extension).
- [Configure lifecycle publishing](vault-client.md#7-add-the-standard-lifecycle-custom-job-types).
