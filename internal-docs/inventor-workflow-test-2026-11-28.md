# Inventor workflow test — 28 November 2026

Tested with Inventor Professional 2025.5, MatStream Connect 1.4.6, local workspace `5f94m0` (115), downloaded shared rules and the relocated Lube Oil sample. Online workspace `p2d7al` was not used.

## Results

- All six export runs succeeded: three assemblies, two drawings and one intentionally unidentified child part. CAD file hashes remained unchanged.
- Three model bundles and two drawing bundles published successfully through the running Connect session. Library count remained 26, with existing identities reused.
- Normal Inventor External Rules → Run Rule was separately verified for ITM-00001 model and drawing. Both receipts report Success=true, ValidationOnly=false, WorkspaceId=115 and WorkspaceSlug=5f94m0.
- The two reviewed publishing rules were individually trusted with user approval. Whole-folder trust and global security protections were not changed.
- Model thumbnails were uploaded. The complete system 3D viewer showed 175 bodies and 284,088 triangles.
- Main drawing BOM: 17 rows, including 1135 mm hose and 1672 mm tubing. Header BOM: 5 rows, including 496 mm pipe. Component links displayed pinned versions.
- Both uploaded PDFs matched the SHA-256 hashes of the real Inventor exports. The embedded PDF viewer was blank in the automation browser; that screenshot is excluded from the guide.
- Solid001.ipt produced a successful Skipped result because both identifiers were empty; no item was published for it.

## Fixes discovered during testing

- Model preview publication now prepares a normal working version when an otherwise unchanged item is frozen by a project pin. Existing pinned snapshots are preserved and normal permission checks apply.
- The shared Engineering BOM tab includes imported Definition links as well as BOM Position links. Rerunning setup repairs only the exact former seeded filter; administrator custom filters and columns are preserved.
- The wizard links to the maintained walkthrough rather than automatically downloading an outdated combined archive. The rules archive README now describes the two main rules correctly.

Regression checks: 39 Manage tests and 33 API tests passed. Documentation uses real screenshots, including the separate iLogic Security Advisor window.

## Environment notes and limits

Local sign-in required the company billing migration. The migration was applied to a restored copy named PMSoftware_InventorWorkflow_20261128, not the original PMSoftware database. Both local API development configurations point to the copy; their original configuration files and a verified SQL backup are retained privately under the task evidence directory. Tenant publishing used the existing local MatStream database.

The existing test workspace was reused rather than erased. No Vault release or Job Processor test was part of this desktop workflow run.

## POS mapping follow-up

The missing position mapping was fixed and seeded through the actual Integrations wizard. The Parts List profile maps POS to the existing Position target and exposes the BOM Position category and Pos Nr text property in its editor. Positions are stored on parent-specific occurrences using the existing version/property model; no schema migration or extra table is needed. Later wizard runs preserve administrator edits using an installation marker.

Both drawings were re-exported and published through the shared iLogic rule and the running Connect User login session. All 22 item/position pairs matched the drawing export exactly: header 1–5; system 1–15, 50 and 51. A repeat header publish reused all five occurrence IDs and their position versions. Library Definition count stayed 26. Earlier parent versions still retain their own links. Both BOM grids were inspected and the complete header screenshot was refreshed with populated position numbers.

Focused checks passed: 41 Manage tests and 26 API tests, including seed customization preservation, text positions, denied writes, frozen-parent refusal and existing revision-preservation checks. Local API and Web builds passed; the strict documentation build passed.

Detailed receipts, export artifacts and test logs are retained locally under `.codex-temp/inventor-workflow-*`; they are not public downloads.
