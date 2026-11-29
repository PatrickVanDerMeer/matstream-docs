# Autodesk Inventor Integration Workflow

Publish models, drawing PDFs and BOMs directly from Inventor to your MatStream Library.

Complete the [shared MatStream setup](index.md) first. It covers the workspace wizard, downloads, Connect installation and shared iLogic files.

The steps below use the Lube Oil System sample. You can use your own saved `.ipt`, `.iam` and `.idw` files instead, with their references available. Files managed in Vault Basic or Professional can use this direct route after you obtain them locally through your normal Vault workflow.

<span id="sign-into-matstream-connect"></span>

## 1. Sign into MatStream Connect

Open the installed Connect application and use **User login** to sign into the destination workspace as yourself. Check the workspace and leave Connect running in the system tray. No workspace API key or Job Processor is required for this route.

<img src="../../images/inventor-integration/06-connect-user-login.png" alt="MatStream Connect Login with the User login tab selected; email hidden" width="376">

<span id="4-unpack-the-sample-and-open-its-inventor-project"></span>

## 2. Unpack the sample and open its Inventor project

1. Extract the **whole sample ZIP** to a writable local folder. Keep **Designs / MatStream Sample** intact.
2. In Inventor, close open documents and open **Projects**.
3. Browse to the extracted **MatStream-Lube-Oil-System.ipj** and make it active.
4. Open **Designs / MatStream Sample / Standards / Lube Oil / ITM-00001.iam**.

![The extracted Lube Oil System open in Inventor 2025](../../images/inventor-integration/03-open-lube-oil-system.png)

The complete system opens with its referenced components. Keep the folder hierarchy intact so Inventor can resolve the saved component references.

<span id="5-tell-inventor-where-the-ilogic-rules-are"></span>

## 3. Tell Inventor where the iLogic rules are

1. Open **Tools → Options → iLogic Configuration**.
2. Under **External Rule Directories**, add `%LOCALAPPDATA%\MatStream\iLogic` from the shared setup.
3. In the iLogic browser, select **External Rules**. Check that **MatStream_PublishModel** and **MatStream_PublishDrawing** are listed.

![Inventor's iLogic Configuration and External Rule Directories](../../images/inventor-integration/04-ilogic-configuration.png)

The screenshot shows the folder used on the test computer. Select your own extracted rule folder from the shared setup.

![The MatStream publishing rules in Inventor's External Rules browser](../../images/inventor-integration/12-external-publishing-rules.png)

The rules already select **Inventor Model Item** and **Inventor Parts List**. If an administrator renamed those profiles, update the profile-name functions in the rule copies. Lookup rules, mappings and automations stay configurable in MatStream.

<span id="6-publish-the-models-and-check-the-library"></span>

## 4. Publish the models and check the Library

1. With **ITM-00001.iam** open, run **MatStream_PublishModel** from **External Rules**.
2. Repeat for **ITM-00006.iam**, found in **Standards / Lube Oil / Lube Oil Header**.
3. Repeat for **APL-100880.iam**, found in **Purchase Parts / Acme**.
4. Open **Library** in MatStream and refresh.

On the first run, Inventor may display an iLogic **Security Alert**. Review the rule and choose **Run the rule** only for the MatStream rule you downloaded and trust. Keep Inventor's general security protection enabled.

![First-run iLogic prompt for the MatStream drawing rule](../../images/inventor-integration/05-first-run-rule-prompt.png)

Inventor may then open a separate **iLogic Security Advisor** window. For the rule you reviewed, select **Assume that this external rule is safe** and confirm. Repeat for the other publishing rule when first used. You do not need to trust every rule in the folder.

![Remember trust for the reviewed external rule only](../../images/inventor-integration/11-trust-this-rule.png)

![Published models and their thumbnails in MatStream Library](../../images/inventor-integration/07-models-in-library.jpg)

Check the model names, descriptions and categories. If their profile enables previews, check the thumbnail and open the 3D model. The model rule publishes model information and previews; it does not build an assembly BOM.

[![The complete Lube Oil System in MatStream's 3D viewer](../../images/inventor-integration/08-published-system-3d-full.png)](../../images/inventor-integration/08-published-system-3d-full.png)

<span id="7-publish-the-drawings-and-check-the-bom"></span>

## 5. Publish the drawings and check the BOM

1. Open **ITM-00006.idw** and run **MatStream_PublishDrawing**.
2. Open **ITM-00001.idw** and run the same rule.
3. Return to MatStream Library and refresh. Open each assembly and select **Bill of Materials (BOM)**.
4. Compare the position numbers, rows, quantities and units with the corresponding drawing's parts list. Check that each assembly also has its drawing PDF attached.

[![The Lube Oil Header BOM in the shared Engineering BOM tab](../../images/inventor-integration/10-header-bom-full.png)](../../images/inventor-integration/10-header-bom-full.png)

The header drawing has five BOM rows, including **496 mm** of pipe. The system drawing has seventeen rows, including **1135 mm** of hose and **1672 mm** of tubing. Existing items keep their categories unless the Import Profile explicitly allows category changes.

Check **Pos Nr** against the drawing's **POS** column: **1–5** for the header, and **1–15, 50, 51** for the complete system. The position belongs to the assembly's BOM row, so the same Library item can have a different position in another assembly.

You now have the model information, drawing PDFs and BOMs in MatStream. Each publication applies the Import Profile lookup rules to reuse matching items and retain their MatStream item numbers.

Publishing runs immediately. It applies your Import Profile mappings and automations; it does not by itself release items for procurement.

## Try the empty-number example

Inside **APL-100880**, the three child files **Solid001.ipt**, **Solid002.ipt** and **Solid003.ipt** intentionally have empty **Part Number** and **Stock Number** values. Open one and run **MatStream_PublishModel**. It is skipped before sending anything to MatStream, so no Library item is created for it. The parent assembly can still publish with its complete preview geometry.

## Next steps

- [Autodesk Vault Integration Workflow](vault-client.md): copy the sample into your Vault working folder, check it in, then test manual and lifecycle publishing using these same rules. Vault Basic users can continue publishing from Inventor.
- [Use the assemblies in an Engineering Project](../../workflows/engineering-project/index.md) to test engineering and procurement release.
- [More sample details and expected results](../lube-oil-system-sample.md).
