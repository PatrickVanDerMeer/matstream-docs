# Inventor downloads

Start with the [Inventor overview](inventor/index.md) if you are unsure which setup to use.

## 1. MatStream Connect

[Download and install MatStream Connect](matstream-connect.md#installation) on the computer that publishes to MatStream. Connect is the general background application; its page covers installation, User login and API key login.

For desktop publishing, install it on your Inventor workstation. For Vault jobs, install it under the Windows account running Job Processor.

## 2. Shared iLogic rules

[Download the shared Inventor iLogic rules](../downloads/MatStream-Inventor-iLogic.zip)

Extract all six `.iLogicVb` files into a permanent folder, for example `%LOCALAPPDATA%\MatStream\iLogic`. Keep them together.

| Main rule | Run it with | Purpose |
|---|---|---|
| **MatStream_PublishModel** | A saved part or assembly | Publish model metadata and enabled thumbnail/GLB previews. |
| **MatStream_PublishDrawing** | A saved IDW drawing with a parts list | Publish its PDF and parts-list BOM against the referenced model item. |

The other files provide supporting drawing steps and the older standalone 3D-only command. For the guided workflow, use the two main rules above.

Follow [Publish from Inventor](inventor/desktop-publishing.md) for the exact External Rule Directories setting, workspace setup and first test. For Vault processing, select these rules using the worker settings described in the [extension package installation instructions](#install-a-vault-package).

## 3. Inventor CAD sample

[Download the complete Inventor CAD sample for Inventor 2025 or later (41.8 MB)](../downloads/MatStream-Lube-Oil-System-Inventor-2025.zip) · [SHA-256 checksum](../downloads/MatStream-Lube-Oil-System-Inventor-2025.zip.sha256)

Includes **3 assemblies, 24 parts and 2 drawings**, a standalone Inventor project and a file-checksum manifest. Three independent pump child parts have empty Part Number and Stock Number values for testing skip behavior.

Follow the [Inventor CAD sample walkthrough](lube-oil-system-sample.md) to open the project and test publishing. This CAD ZIP does not install Connect or any Vault extension.

## Vault extension and worker packages

Choose the package for the Vault application that will load it. **Every package includes its source files**, shared iLogic rules, installation/build instructions and a file-checksum manifest. The client extension and Job Processor worker are separate components.

The extension DLLs include their Vault year: **MatStream.Vault.ReleaseCapture.2025.dll**, **.2026.dll** or **.2027.dll**, and **MatStream.Vault.PublishingWorker.2026.dll** or **.2027.dll**. Copy the complete component with its matching registration file. The job types **MatStream.PublishReleasedModel** and **MatStream.PublishReleasedDrawing** stay unchanged.

| Vault version | Download | Included components | Runtime and verification |
|---|---|---|---|
| **2025** | [Extensions with source](../downloads/MatStream-Vault-2025-Extensions.zip) · [SHA-256](../downloads/MatStream-Vault-2025-Extensions.zip.sha256) | Vault Client extension; **no 2025 Job Processor worker** | Client uses .NET Framework 4.8. Release build and isolated client checks pass. |
| **2026** | [Extensions with source](../downloads/MatStream-Vault-2026-Extensions.zip) · [SHA-256](../downloads/MatStream-Vault-2026-Extensions.zip.sha256) | Vault Client extension, Job Processor worker, publishing host and rule-settings application | **2026.4 or later**, .NET 10 x64. Release builds and isolated client/worker checks pass against the installed **2026.4 SDK/client (31.4.59.0)**. Earlier 2026 clients need a separate .NET 8 build. |
| **2027** | [Extensions with source](../downloads/MatStream-Vault-2027-Extensions.zip) · [SHA-256](../downloads/MatStream-Vault-2027-Extensions.zip.sha256) | Vault Client extension, Job Processor worker, publishing host and rule-settings application | .NET 10 x64. Release builds and isolated worker checks pass. |

[Download the shared source separately](../downloads/MatStream-Vault-Extensions-Source.zip) · [SHA-256](../downloads/MatStream-Vault-Extensions-Source.zip.sha256)

The illustrated setup uses Vault Client 2025 or 2027 with Vault Server/Job Processor 2027. Do not install the 2027 worker into Job Processor 2025. For other combinations, check Autodesk's client/server compatibility and select each component for its host version.

Autodesk changed the runtime within the 2026 release line: <a href="https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Compatibility-of-NET-Framework-4-8-plug-ins-with-Vault-2026.html" target="_blank" rel="noopener noreferrer" title="Opens in a new tab">2026 through 2026.3 uses .NET 8; 2026.4 and later uses .NET 10</a>. Use the matching update and SDK. Support for future Vault releases will be added through version-specific builds of the shared source after compatibility checks.

### Install a Vault package

1. Extract the ZIP and read its **README.md** and **package.json**. Install the matching Vault Client/Job Processor and required .NET runtime first.
2. Close Vault Client, Job Processor and the MatStream publishing settings/host.
3. Open PowerShell as administrator in the extracted folder. Preview with `./Install.ps1 -Component Client -WhatIf`, then install the client with `./Install.ps1 -Component Client`.
4. On a matching Job Processor computer, use `./Install.ps1 -Component Worker` when that package includes a worker. This installs the client, worker and rule-settings application.
5. Copy the bundled **iLogic** files into a permanent folder and select the two rules through **Tools → MatStream → iLogic rules…**. Connect supplies the active workspace and API key.

The installer checks the Vault year and payload checksums, backs up existing component folders and preserves saved settings and credentials. It does not configure lifecycle transitions, start processing or submit jobs. **These packages were compiled and checked in isolation; a new live publishing run was not performed for this download release.**

The source includes the required Connect source dependencies and build scripts. Autodesk SDK DLLs, private signing keys, credentials and live Vault settings are excluded. Source builds generate a local development signing key; the included README explains the SDK paths, commands and isolated tests.

The Connect, rule and CAD downloads above do not install Vault extensions. Follow the [Autodesk Vault Integration Workflow](inventor/vault-client.md) for the installation locations and configuration.

## Workspace setup wizard

In MatStream Manage, select **Integrations → Autodesk Inventor / MatStreamConnect** and apply setup to create or retain the workspace's Import Profiles and related configuration. Its completion screen links to the walkthrough and downloads.

Use the current Connect and shared-rule downloads above for these instructions. An older combined package can contain an earlier application or rule set; the standalone rule ZIP includes **MatStream_PublishModel**.
