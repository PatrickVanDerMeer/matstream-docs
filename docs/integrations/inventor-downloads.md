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

Follow [Publish from Inventor](inventor/desktop-publishing.md) for the exact External Rule Directories setting, workspace setup and first test. The same tested rules can be selected in the [Vault worker settings](inventor/vault-publishing.md#3-select-the-tested-rules).

## 3. Lube Oil System CAD sample

[Download the complete Lube Oil System for Inventor 2025 or later (42.4 MB)](../downloads/MatStream-Lube-Oil-System-Inventor-2025.zip) · [SHA-256 checksum](../downloads/MatStream-Lube-Oil-System-Inventor-2025.zip.sha256)

Includes **3 assemblies, 25 parts and 2 drawings**, a standalone Inventor project and a file-checksum manifest. Three independent pump child parts have empty Part Number and Stock Number values for testing skip behavior.

Follow the [Lube Oil System walkthrough](lube-oil-system-sample.md) to open the project and test publishing. This CAD ZIP does not install Connect or any Vault extension.

## Vault extension and worker package

Obtain a package matching your Vault Client/Job Processor version from your administrator. The Connect, rule and CAD downloads above do not install Vault extensions. Follow [Vault Workgroup and Professional setup](inventor/vault-publishing.md) for the installation locations and required roles.

## Workspace setup wizard

In MatStream Manage, select **Integrations → Autodesk Inventor / MatStreamConnect** and apply setup to create or retain the workspace's Import Profiles and related configuration. Its completion screen also offers configured download links.

Use the current Connect and shared-rule downloads above for these instructions. An older combined package can contain an earlier application or rule set; the standalone rule ZIP includes **MatStream_PublishModel**.
