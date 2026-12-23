# Classify Inventor models and BOM components

Classification reads the model metadata supplied by iLogic and chooses a MatStream category and property values. It reads individual JSON fields, such as `Model Type`; it does not search for an entire JSON string. Classification runs automatically during publishing.

![Inventor publishing data flow: PDF and drawing metadata go to Inventor Drawing; the parts list and component metadata go to Inventor Parts List; classification selects model categories while Lookup preserves matched identities.](../../images/inventor-integration/classification-data-flow.svg)

[Open the data-flow infographic](../../images/inventor-integration/classification-data-flow.svg).

## Where to configure the rules

Open **Configuration → Import Definitions → Inventor Parts List → Automations**. Use **Classify** to select:

- **Model parent:** rules for the model referenced by the drawing's parts list.
- **BOM components:** rules for each component represented in that parts list. Each component uses its own metadata, not the parent assembly's type.

**Inventor Model Item → Automations** configures classification for the separate `MatStream_PublishModel` route. **Inventor Drawing** handles the PDF document; the PDF remains a Drawing rather than becoming an Assembly or Weld Assembly.

Manage seeds useful rules for new installations. Administrators can edit their conditions, categories, properties, enabled state and order in the application. Setup reruns preserve administrator customizations; an older installed profile may need its rules configured explicitly.

## Default rules and their order

| Order | Incoming metadata condition | Category | Purchased |
|---|---|---|---|
| 1 | `Model BOM Structure` equals `kPurchasedBOMStructure` | Part | true |
| 2 | `Model Type` equals `Weld Assembly` | Weld Assembly | false |
| 3 | `Model Type` equals `Assembly` | Assembly | false |
| 4 | `Model Type` equals `Part` | Part | false |

Enabled rules run from top to bottom. These defaults stop after the first match, so a purchased assembly becomes **Part**, Purchased **true**. Comparisons ignore capitalisation and surrounding spaces. A missing field does not match. If no rule matches, the configured default category remains the proposed category.

Click the gear beside a rule to change its metadata field, expected value, category, property actions or **Stop after this rule matches**. Property actions apply where the properties are assigned to the effective category.

## What iLogic supplies

`MatStream_PublishDrawing` exports the PDF and drawing/model metadata. When a parts list exists, it also exports:

- **XLSX:** the drawing's parts-list columns, positions and quantities.
- **parts-list.json:** values for each row plus its referenced component's `Model Type`, `Model Document Type`, `Model Subtype`, effective `Model BOM Structure` and metadata status.

The Excel sheet does not need a Category column. MatStream uses the per-component JSON to classify each matched or newly created component definition. **BOM Position** occurrences remain BOM Positions; their linked definitions receive the Part, Assembly or Weld Assembly category.

Merged rows must have consistent component metadata. Missing or ambiguous component metadata reports an error when component classification is enabled. This workflow enriches the drawing's parts list; it does not replace it with a separate full assembly BOM export.

## Change the category of an existing item

**Allow category changes for existing items** is off by default. New items receive the classification category; existing items keep their category until an administrator enables this option. It is a profile setting, not a one-item override, so review the rules before enabling it.

1. Check that Connect points to the intended workspace.
2. Open **Inventor Parts List → Automations** and review the **BOM components** rules.
3. Enable **Allow category changes for existing items** and save the profile. This permits matching classification rules to change existing categories during subsequent imports through this profile.
4. Publish the drawing using `MatStream_PublishDrawing`.
5. In Library, check the component's category and history. Check the parent model's Uses/BOM and PDF link too.

Lookup identifies the existing records; classification changes their categories. Keep unique, stable component keys so an update matches the intended definition. A category change can create a new history version according to the category's version policy; it does not require deleting or recreating the item.

### Verified example: Header becomes Assembly

In **CAD Integration Fresh Test (wnnfwf)**, **ITM-00006 — Header** had initially been created as Part before the component classification rules were installed. Its exported metadata correctly contained:

```json
{
  "Model Type": "Assembly",
  "Model BOM Structure": "kNormalBOMStructure",
  "Component Metadata Status": "Valid"
}
```

After enabling category changes and republishing **ITM-00001.idw**, Header changed from **Part to Assembly**, version 2. Its entity identity was preserved. The same parent model, PDF and all 17 BOM memberships remained; no duplicate entities were created. This desktop test was verified on 23 December 2026.

## Convert an Assembly to a Weld Assembly

Changing a filename, description or MatStream category does not convert an Inventor assembly into a weldment. Convert the actual assembly to a weldment using Inventor's normal workflow, save it and ensure the publishing drawing resolves that updated model. Follow your normal Vault permissions and checkout process where applicable.

1. Confirm that the **Weld assemblies** rule is enabled and appears before the general Assembly rule.
2. For an existing MatStream item, enable **Allow category changes for existing items** in the profile used for publication.
3. Publish the drawing. The drawing rule detects the referenced weldment component definition and is designed to export `Model Type = Weld Assembly`.
4. Verify that MatStream selected **Weld Assembly**, retained the same entity identity and preserved the BOM and document links.

The Header weldment conversion was also verified on 23 December 2026: the next publication exported `Model Type = Weld Assembly` and `Model BOM Structure = kInseparableBOMStructure`. Header became Weld Assembly, version 3, with the same entity identity, all 17 BOM memberships and the PDF link retained. Check the exported metadata if your item remains Assembly: the drawing may still reference an ordinary assembly or an older local copy. The purchased rule takes precedence when the effective BOM structure is Purchased.

## Working BOM version references

Open **Inventor Parts List → Mappings → Parts List (BOM) → Working BOM version references**:

- **Latest** (default): imported working BOM positions and their component-definition links follow the current version.
- **Pinned imported version**: those links retain the versions selected during the import.

The setting controls subsequent imports. Changing it does not rewrite existing structures automatically. Historical and released BOMs retain exact pinned references regardless of this working policy. When a working parent is versioned, shared BOM positions receive separate working versions so the historical position remains pinned while the working position can continue to follow Latest. Entity identities, quantities and BOM membership are retained. The separate PDF attachment policy is unchanged.

## Desktop Inventor and Inventor Server

The shared drawing rule supports desktop Inventor and Vault Job Processor's Inventor Server. The worker supplies the server host and unattended arguments. Both routes use the drawing parts list and component metadata; classification does not require adding a separate full assembly BOM export to the server route.

If Vault model-release jobs have already published the component definitions, the drawing import can match them and preserve their categories with category changes disabled. Ensure those publications have completed successfully before relying on them; a Vault Released state alone does not prove that the MatStream publishing job completed.

See [Publish from Inventor](desktop-publishing.md), the [BOM import reference](../inventor-bom.md) and [Import Definitions](../../features/import-definitions.md).
