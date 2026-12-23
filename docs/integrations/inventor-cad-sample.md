# Inventor CAD sample

Download a complete Inventor example and use it to test model, PDF and BOM publishing to your own MatStream workspace.

[Download the Inventor CAD sample ZIP (41.8 MB)](../downloads/MatStream-Sample-Assembly-Inventor-2025.zip)

[Download the SHA-256 checksum](../downloads/MatStream-Sample-Assembly-Inventor-2025.zip.sha256)

## What is included

| Content | Quantity |
|---|---:|
| Assemblies | 3 |
| Parts | 24 |
| Drawings | 2 |

The ZIP also includes a standalone Inventor project, opening instructions and a file-checksum manifest. It preserves the **Designs / MatStream Sample** hierarchy. Both drawings and all assemblies and parts were opened using Autodesk Apprentice **2025.5** after extraction to a different folder, with no missing references or references resolving outside that extraction.

The package contains CAD files, not a Vault database backup, Connect installation or API credentials. Opening the supplied geometry does not require the author's Vault server or Content Center database. Generated component files are included.

## Open the sample in Inventor

Use **Inventor 2025 or later**; Inventor 2025.5 is the recommended baseline for these saved files.

1. Download and extract the **entire ZIP** to a writable local folder. Do not open CAD files inside the ZIP.
2. In Inventor, close any open documents and open **Projects**.
3. Browse to the extracted **MatStream-Sample-Assembly.ipj** and make it the active project.
4. Open the main assembly, **ITM-00001.iam**, from the location below.
5. Open **ITM-00001.idw** to see the main drawing and its parts list.

```text
MatStream-Sample-Assembly/
  MatStream-Sample-Assembly.ipj
  README.txt
  MANIFEST.json
  Designs/
    MatStream Sample/
      Purchase Parts/
        Acme/
          APL-100880.iam
          APL-100880/
            Solid001.ipt
            Solid002.ipt
            Solid003.ipt
        ASME/
          ITM-00002.ipt
          ITM-00003.ipt
          ITM-00004.ipt
          ITM-00023.ipt
        Meridian/
        Vulcan/
      ITM-00001.iam
      ITM-00001.idw
      ITM-00001/
        AIP/
          ITM-00007.ipt
      Standards/
        Header/
          ITM-00005.ipt
          ITM-00006.iam
          ITM-00006.idw
```

The header assembly and drawing are **ITM-00006.iam** and **ITM-00006.idw**. Keep the folder hierarchy intact so Inventor can resolve the saved component references.

## Prepare MatStream and Connect

1. Use a workspace intended for testing. In **MatStream Manage**, run the workspace setup wizard with **Integrations → Autodesk Inventor / MatStreamConnect** selected.
2. Confirm that **Inventor Model Item** and **Inventor Parts List** exist and are enabled under **Configuration → Import Definitions**. The former handles model/parent lookup, mappings and classification; the latter handles drawing parts-list rows.
3. [Install the current compatible MatStreamConnect and download the shared iLogic rules](inventor-downloads.md). Keep the rule files together and add their folder under Inventor's **Tools → Options → iLogic Configuration → External Rule Directories**.
4. Start Connect. For the first desktop test, use **User login**, sign in as yourself and confirm that Connect shows the intended workspace. Your account needs the normal permissions to create/update the items and publish their files.

This walkthrough uses **MatStream_PublishModel.iLogicVb** and **MatStream_PublishDrawing.iLogicVb**. Use a Connect build supporting those shared publishing rules. The older **MatStream_PublishGLBModel** rule is a separate viewer-asset command and is not the model-publication step below.

Profile names are selected inside the rules: `ModelImportProfileName()` defaults to **Inventor Model Item**, and `BomImportProfileName()` in the drawing rule defaults to **Inventor Parts List**. If you renamed the workspace profiles, update those functions in your rule copies. Maintain lookup queries, field mappings, category/Purchased automations and 3D optimization in the workspace's Import Profiles.

## Publish models, then drawings

These desktop steps do not require Vault or a lifecycle release.

1. Open **ITM-00001.iam** and run **MatStream_PublishModel** from the iLogic browser's **External Rules** tab. This publishes the model metadata and enabled thumbnail/GLB previews. It does not extract an assembly BOM.
2. Repeat with **ITM-00006.iam** and **APL-100880.iam** to test their individual model publications.
3. Open **ITM-00006.idw** and run **MatStream_PublishDrawing**. It publishes the drawing PDF and imports the drawing's parts list as the header's BOM.
4. Open **ITM-00001.idw** and run **MatStream_PublishDrawing** to publish the complete system's PDF and BOM.
5. Check Connect's Activity log and the results in the workspace Library.

With the supplied profile names and default mappings, verify:

- **ITM-00001** and **ITM-00006** represent the models, using the categories selected by your profile automations.
- **ITM-00001.pdf** is attached to the ITM-00001 model, and **ITM-00006.pdf** to ITM-00006. Inspect the PDFs and compare each imported BOM with its drawing's parts list, including quantities and units.
- **APL-100880** is identified by Part Number **APL-100880** and Stock Number **ITM-00012**. Lookup rules determine whether it reuses an existing workspace item; imported filenames do not force creation of a new parent.
- Model previews appear where their Import Profile settings enable them. Open the 3D viewer to inspect the complete model.
- Repeating a publication reuses the intended items according to the configured lookup rules, rather than creating duplicate Library items.

Custom numbering, mappings and automations can change the resulting item names and categories. Publishing alone does not release MatStream items or project procurement demand unless you configured an automation to do so.

## Test skipping unidentified parts

The simplified **APL-100880.iam** has only three standalone child parts: **Solid001.ipt**, **Solid002.ipt** and **Solid003.ipt**. They contain geometry without links to the original component files. Both **Part Number** and **Stock Number** are intentionally empty in each child.

1. Open one of those child parts directly.
2. Confirm both identifiers are empty in **iProperties → Project**.
3. Run **MatStream_PublishModel**.
4. Confirm that no Library item was created for that child. The rule exits before sending the publication to Connect and records **Skipped: both Part Number and Stock Number are empty.** in its local skip result/trace.

If either identifier is populated, this skip condition no longer applies. Publishing APL-100880 itself still publishes the identifiable parent and its complete preview geometry; empty child identifiers do not remove geometry from its 3D model.

## Optional: test through Vault Job Processor

Use a machine with the matching MatStream Vault Client extension, publishing worker and Connect build installed.

1. Add the extracted CAD files to your own test Vault, preserving their folders and references. Check them in completely.
2. On the Job Processor computer, start Connect and use **API key login** with a key created in the destination workspace. The API key is workspace-bound; do not include it in a CAD package.
3. Under **Tools → MatStream → iLogic rules**, select the same drawing and model rule files you tested on the desktop. Those are the two worker settings; the profile names remain in the rules.
4. For a manual test, right-click a checked-in model or drawing and choose **MatStream → Publish (job processor)**. Work in Progress files are allowed. Resume Job Processor and inspect the published result in the workspace.
5. For an automatic release test, configure the normal Vault lifecycle **Custom Job Types** on the appropriate transitions into a released state:

    | File type | Custom Job Type |
    |---|---|
    | IPT / IAM model | `MatStream.PublishReleasedModel` |
    | IDW drawing | `MatStream.PublishReleasedDrawing` |

6. Sign into the **MatStream Connect User login** connection on the releasing computer. This MatStream user must be allowed to perform the same publishing actions manually. The Autodesk email is not used for publishing attribution. Account capture follows the configured lifecycle jobs automatically; check **Tools → MatStream → Release account status**. Regular Vault users need **Object Get Attributes** and **Object Set Attributes** in addition to their normal file/lifecycle permissions.
7. Release a test file and check the job result, captured executing email and published model/PDF/BOM. The API key provides the connection; it does not bypass the executing user's permissions.

Publishing always runs with validation-only off. If you queue one of the three unidentified child parts individually, the worker should complete successfully with the **Skipped** result and no MatStream item creation.

For connection setup and authorization details, see [MatStreamConnect](matstream-connect.md). For profile mappings and drawing parts-list import, see [Inventor BOM import](inventor-bom.md).
