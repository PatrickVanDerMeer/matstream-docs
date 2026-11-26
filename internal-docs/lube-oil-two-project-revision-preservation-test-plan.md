# Lube Oil System — two-project engineering and revision-preservation test plan

Status: **Planned — not executed**. Prepared 24 November 2026.

## Objective

Complete the Engineering flow for Project A using the current Lube Oil Assembly, release its project positions to procurement, then revise the design in Inventor and use the revision in Project B. Demonstrate that:

1. Project A retains its exact engineering BOM, quantities, item versions, drawings, documents, certificates and links after newer Library versions are published.
2. Project B uses the deliberately selected revised configuration and its own procurement/document context.
3. Vault can retrieve and Inventor can open the original Project A assembly and drawing with their original dependencies after the revision exists. This is a separate Vault/Inventor acceptance result; MatStream preservation does not prove CAD retrieval.

Use the existing final-state and version/link model. Pin the current target versions when freezing the project configuration; do not introduce snapshot tables or a parallel preservation mechanism.

## Scope and execution boundaries

This document authorizes no execution. Do not create projects, change lifecycle states, revise CAD files or publish as part of writing/reviewing this plan.

The primary fixture is **ITM-00006 — Lube Oil Header**, the assembly already published from Inventor. Test it directly in two new clearly named projects. It is a subassembly of the complete **ITM-00001 Lube Oil System/Skid**. After the header test passes, repeat the same sequence with ITM-00001 and its full nested BOM if that model/drawing set is available. Do not claim the complete system passed from a header-only test.

Use local MatStream, local Vault and test documents. Use ordinary UI/workflows and the installed iLogic → MatStream Connect → API Import Profile path. Do not alter existing unrelated project records, item numbers or source associations. Revising the selected shared engineering definition is an intentional part of the later execution; retain all previous versions. Do not delete or purge historical files. Use no real supplier messages, purchase commitments, stock postings, client shares or payments in the core test.

Project labels below are descriptive; let the configured numbering scheme allocate their actual numbers:

| Fixture | Purpose |
| --- | --- |
| Project A — Lube Oil / Original configuration | First engineering/procurement baseline; must remain unchanged by later design publications |
| Project B — Lube Oil / Revised configuration | New project using the revised assembly |
| A0 | Manifest of Project A immediately after its engineering release |
| A1 | Same manifest after Project B and all revision challenges |
| B0 | Manifest of Project B after its engineering release |

## Known starting point — recheck before execution

These are observations from completed integration tests, not assumed project baselines:

| Object | Last verified state |
| --- | --- |
| ITM-00006.iam / MatStream ITM-00006 | Assembly revision C; existing MatStream definition 18691 in local workspace 115 |
| ITM-500003.idw / ITM-500003.pdf | Drawing revision C, published by job 69; drawing definition 18699, stored PDF 1380 |
| ITM-00006.pdf | Separate original drawing, revision B; definition 18697, stored PDF 1376 |
| ITM-00023 / MFF-161120 | Latest MatStream model revision D; this does not establish which revision an assembly consumes |
| ITM-00022 / MFF-100821 | Revision A, normal BOM structure, Part / Purchased=false after job 65 |
| Release actor | Vault PM; Autodesk email pvdmeer@pmsoftware.nl; native lifecycle attributes tested successfully |
| Shared metadata profile | Inventor Model Item; BOM profile Inventor Parts List |

The header BOM last verified after job 69:

| Item | Description | Quantity | Unit |
| --- | --- | ---: | --- |
| ITM-00023 | Reducing tee / MFF-161120 | 3 | pc |
| ITM-00002 | 1-inch half coupling / MFF-120820 | 2 | pc |
| ITM-00003 | Half-inch half coupling / MFF-080420 | 1 | pc |
| ITM-00004 | Three-quarter-inch half coupling / MFF-080620 | 2 | pc |
| ITM-00005 | Pipe | 496 | mm |

Both PDFs must remain identifiable as distinct drawings linked to the same assembly. Assembly, drawing and component revision labels are independent. Record exact version IDs and file hashes; matching a revision letter alone is insufficient.

## Preconditions and configuration review

1. Record workspace, Vault, server, Inventor version, Vault Client version, Job Processor version, Connect version and installed rule hashes. Use a CAD version capable of opening all selected files. Do not save historical Inventor 2025 files through Inventor 2027 during the retrieval check.
2. The current workspace was seeded with Integrations only. Review/install the required **Engineering Project configuration** through Manage before executing the project flow. Record missing configuration as a prerequisite gap, not a failed preservation check. Preserve existing Import Profiles, mappings, ordered lookups, automations and administrator customizations; do not seed a second sample copy of the published items.
3. Verify Project and BOM Position categories, Library insertion assignment rules, units, Engineering lifecycle, Library release lifecycle, procurement handover, project documents, required vendor documents and MR automation. Record the configured path to **Ready for Procurement**. Some configurations call it **Engineering Ready → Release to Procurement**; record actual state IDs and final-state flags rather than assuming the labels are equivalent.
4. Review the configured release transition's **materialize project BOM position and pin engineering version** behavior. Verify it acts on the intended nested project positions as well as the top-level assembly. A final-state flag by itself is not evidence that every dependent link has been pinned.
5. Record Import Profile lookup rules and whether classification may change existing categories. Confirm separate model metadata and drawing BOM/PDF responsibilities. New model releases must not replace project-specific procurement records or rebuild the drawing BOM from an assembly API.
6. Verify PM can perform the planned transitions, read the queue, and get/set entity attributes; the captured MatStream user must have normal publishing permissions. Confirm the actual release triggers: models use Simple Release Process into Released; drawings use the configured Flexible Release Process **For Review → Released**, not an unconfigured direct WIP → Released transition.
7. Prepare synthetic versioned evidence: one controlled specification, one supplier document/manual and one material certificate for an actual selected component. Give each a visible revision/issue marker and unique contents. Label certificates **TEST — NOT VALID FOR PROCUREMENT**. Certificates concerning a batch/PO/project must stay attached to that context rather than being treated as universal item certificates.
8. Capture a pre-execution manifest and retain normal backups/recovery information. Include pre-existing Library definitions, project counts, source links and document hashes to distinguish intended changes from side effects.

## Evidence manifest

For A0, A1 and B0, capture the complete nested engineering/procurement/document graph, not only the visible top-level rows:

| Evidence | Required fields |
| --- | --- |
| Project/position | Project ID, parent path, occurrence ID and version, category, lifecycle/state and final flag |
| Definition | Item number, Part Number, Manufacturer, definition ID/version ID, engineering revision, category, Purchased |
| BOM/link | Parent/child IDs and version IDs, link ID/type, position number, quantity/unit, Follow latest value, explicit target version, inherited/materialized source |
| File/document | Document ID/version/revision, stored-file ID, original filename, SHA256, lifecycle/state, owner/project/PO/batch context |
| Procurement | MR and source-position IDs, requested quantity/unit, item-version reference, supplier-document requirements, status, PO links if exercised |
| CAD | File master ID, exact iteration/version/revision, referenced dependencies and their exact IDs/versions, file SHA256, Inventor project/model state |
| Publication | Job ID/type/result, release email/Vault actor, iLogic rule hash, profile IDs, exact acquired file list, completion response and artifact hashes |

Capture screenshots for human review and machine-readable manifests for comparison. UI lookup labels must agree with the versions actually returned by downloads and API responses. Validate nested links, document references and dynamically filtered document lists, including targets outside the BOM tree.

## Test sequence

### E01 — Establish the original CAD and Library configuration

1. Review the current ITM-00006 assembly and ITM-500003 drawing in Inventor. Record which versions of every component are actually consumed. In particular, compare the tee's consumed version with latest ITM-00023 revision D; do not substitute latest automatically.
2. Ensure the drawing parts list corresponds to the intended original assembly configuration. Record displayed component revisions and quantities. Resolve any stale drawing before freezing the baseline.
3. Check in and publish the intended original configuration through the normal jobs. Review model and drawing results separately, including email capture and category mappings.
4. Record the original released assembly and drawing iterations, all dependencies, PDF hashes and the original parts-list export. Use these records as the Vault baseline even if property synchronization creates later iterations within the same revision.

**Pass:** One Library assembly identity, two distinct drawing identities where applicable, the intended BOM and no duplicate parts from repeated publication. The old configuration is retrievable by recorded version IDs.

### E02 — Create Project A and add the assembly

1. Create Project A through the normal Engineering project flow; record owner, project number, dates and required fields. If starting from a quotation is part of the configured workflow, use a clearly labelled local test quotation.
2. Insert the existing **ITM-00006 Assembly** from Library, quantity 1 pc. Do not insert its PDF as the root or create another Library item. For the later full-system run, insert ITM-00001 once and expand down to ITM-00006.
3. Expand all BOM levels. Review occurrence categories, units, inherited rows, both drawing relationships and the definition versions selected by each link.
4. Link the synthetic specification, manual/vendor document and certificate using their intended project/item/PO context. Give Project A at least one project-specific document that must never appear in Project B automatically.

**Pass:** Correct project structure and engineering baseline; all required records are reachable from Project A without depending on an unexplained global latest search.

### E03 — Complete Engineering and release Project A to procurement

1. Review/release the exact Library versions required by the project; record any transition criteria that block release of non-final linked engineering versions.
2. Move every in-scope project engineering BOM position through review/approval and into **Ready for Procurement**, or the configured equivalent. Do not bulk-change PDFs, certificates, MRs or folders into a BOM lifecycle: each follows its own lifecycle.
3. For a manufactured assembly, review the configured Make/Buy handling. For purchased components, review required supplier documents, units, quantity and demand. Do not create purchasing demand for both an assembly and all its children unless the configured supply method explicitly requires it.
4. Verify release materializes/pins the project positions and freezes the appropriate links to the exact item and document versions. Inspect nested BOM and attachment/reference links. A relation still following latest must be explained and must not change Project A's released package.
5. Verify configured MRs are created once for uncovered demand with the correct source project position, item version, quantities/units and required dates. Retry the release action where supported and verify no duplicate MRs.
6. Complete the configured Engineering review and document acceptance steps. Capture **A0**, including all project links and downloaded file hashes. A frozen issued document register may be used as additional evidence, but it must not hide a drifting project BOM.

**Pass:** Every in-scope engineering position has the intended handover state; the exact released engineering graph and applicable project document versions are pinned. No unintended live Follow latest dependency remains in that frozen graph.

### E04 — Revise the design in Inventor/Vault

Use the same engineering identities with new revisions, not Copy Design to new item numbers. Record the actual next revisions; do not hard-code that every file advances to the same letter.

1. Start a new revision of ITM-00006.iam and its selected drawing. Make an obvious, measurable design change: for example, change the pipe length from **496 mm to 600 mm**, updating the geometry and drawing parts list consistently.
2. Make one controlled component revision change as well, or explicitly select a newer existing component revision. Prefer a changed/replaced component in addition to the quantity change so version substitution is detectable. Record expected Part Number/Manufacturer matching and whether this is a new item or a new version of the same item.
3. Update Inventor references deliberately and check in children, assembly and drawing in the correct order. Keep the historical baseline intact.
4. Release changed models through their model job; check metadata, engineering revision and Purchased/category behavior. Before drawing publication, confirm Project A has not changed.
5. Release the revised drawing through **For Review → Released** and allow its job to export the drawing PDF/parts list and publish the BOM. Record the job's exact acquired dependency versions.
6. Download the new PDF; verify the new dimension and revision, and confirm the new BOM quantities. The two drawings may intentionally reference different assembly revisions; record each relationship rather than moving both to latest implicitly.

**Pass:** The Library exposes the new engineering revision under the existing assembly identity, the revised drawing has a new stored version, and Project A still matches A0.

### E05 — Create Project B using the revision

1. Create Project B separately and insert the revised assembly from Library once, quantity 1 pc.
2. Verify the exact assembly/child versions and revised quantity (600 mm in the example). Review documents individually: retain an unchanged approved document only if applicable, and add new issue versions where the revision requires them.
3. Use distinct synthetic project/PO/batch certificates for B. A certificate for A's supplied material must not become B's evidence just because Part Number matches.
4. Complete the same Engineering review and procurement-release flow as E03. Verify new project occurrences/MRs and their source/version pins. Project B must not reuse or modify Project A's MR/PO/document occurrence by accident.
5. Capture **B0**. Re-publish the same revised drawing once through the manual command to check idempotency: no duplicate Library assembly, PDF definition, BOM row or project requirement.

**Pass:** B uses the revised engineering configuration; A and B have separate project/procurement identity while deliberately sharing engineering definitions where appropriate.

### E06 — Challenge Project A's preservation

Compare with A0 immediately after each challenge, then capture A1:

| Challenge | Required result for Project A |
| --- | --- |
| New assembly/model revision published | Original linked assembly and child versions remain selected |
| New drawing PDF and BOM published | Original drawing bytes/revision and original BOM quantities remain available through the project |
| New specification/manual issue uploaded | A retains its selected old issue; B may select the new issue |
| New certificate issue uploaded for the same source document | A retains its original accepted version and original project/PO/batch provenance |
| A component gets a newer revision, category or Purchased value | A's frozen engineering version/properties do not silently resolve to latest |
| Repeat publish, page refresh, new browser session and service restart | Same project graph and file hashes; no dependence on cached old values |
| Open project document list, details, download, BOM export and linked-item navigation | Each view returns the same intended historical targets, including nested/indirect links |

Check any **Follow latest** link explicitly. Record its before/after target versions. If a frozen project resolves a newer item or document through that link, fail the test even if an older file can still be found manually in Library history.

Do not demand that a project can never change operationally: later MR delivery/status updates are allowed through its normal workflows. The invariant is that a Library publication cannot silently replace its released engineering definition versions, BOM composition or selected document/certificate evidence. Deliberate changes to Project A require its own reviewed change process and a new recorded baseline.

**Pass:** A1 equals A0 for the frozen engineering/document graph and file hashes. Record any permitted operational differences separately with their triggering action.

### V01 — Retrieve Project A's original configuration from Vault

Run this independently of MatStream, after the new revisions exist:

1. Close all Inventor documents. Use a separate clean working folder and appropriate Inventor .ipj/search paths, with no current model or Content Center generated files silently satisfying historical references from another workspace. Retain existing working files; do not delete them to prepare this test.
2. Locate the recorded original assembly and drawing iterations/revisions in Vault history. Use historical retrieval and inspect the entire dependency selection before downloading. Choose exact recorded versions where available; document actual command/options and any released/revision bias. Do not rely on the default latest selection.
3. Compare the retrieved dependency manifest and file hashes with E01. Include recursive subassemblies, derived parts, tube/pipe members, external references and required Content Center files.
4. Open the retrieved assembly locally in the compatible Inventor version, read-only, with no checkout. Record resolved file paths and component revisions/model states. Decline latest-reference updates and migration/save prompts during this verification.
5. Verify original geometry and BOM quantities, such as the original 496 mm pipe. Open the matching historical drawing and verify its original views, dimensions, parts list and revision. Do not save an updated historical drawing.
6. Close the old configuration. Open Project B's retrieved revised configuration in a different clean session/folder and verify its changed geometry and dependency versions. Reopen A once more to expose cached/latest reference substitution.

**Pass:** Both historical and revised configurations open with the intended resolved dependencies, no missing files and no automatic reference replacement. An old top-level IAM opening with newer children is a failure, even if it opens without an error. Record model/drawing bytes before opening separately from any runtime display/update behavior.

Autodesk explicitly documents that normal Vault Client **Open** retrieves latest dependencies; it is not sufficient evidence for this historical retrieval test. Revision bias and released bias are different, and neither should be assumed to mean exact original check-in bytes. Validate selected versions against the manifest.

## Optional downstream Engineering continuation

After the core preservation test passes, extend the same two projects through test supplier selection, MRs/POs, supplier document requirements and accepted certificate uploads. Verify each PO line and evidence package is tied to the intended project and item revision. If testing manufacture, production readiness, material issue, inspection, finished-output receipt and as-built transmittal, treat those as separate controlled stages with synthetic evidence and explicit authorization for stock or external communications.

The system-level repetition should cover motor ITM-00021, pump ITM-00012, header ITM-00006 and all actual remaining ITM-00001 BOM children. Take quantities from the checked/approved system drawing; do not invent the full-system BOM from the header fixture. This continuation complements the existing Engineering guides rather than making the header-only test look like a completed manufacturing/handover rehearsal.

## Completion and defect recording

| Gate | Acceptance |
| --- | --- |
| Engineering A | Project and all in-scope positions reviewed and released to procurement with correct pins and demand |
| Revision publish | Same item identities, new engineering versions, correct drawing-derived BOM/PDF and captured Autodesk email |
| Engineering B | Revised configuration selected and released, distinct project context, no duplicate definitions or demand |
| MatStream preservation | A0/A1 frozen graph and file hashes match in every tested view and download |
| Vault historical retrieval | Original and revised CAD configurations independently retrieved/opened with correct dependencies |

Record each case as **Not run / Pass / Fail / Blocked**, with executor, time, actual project/item/version IDs, job IDs, evidence location and defect reference. A missing configuration prerequisite is Blocked; an observed latest-version substitution is Fail. Stop and preserve evidence on failure before repairing a link or rerunning an import; a repair is not a passing first result.

Core tests are complete only when both MatStream preservation and Vault historical retrieval pass. Report optional downstream and full-system cases separately. Archive test evidence rather than deleting historical versions, projects or issued records as cleanup.

## References

- [Engineering — add the assembly](../docs/workflows/engineering-add-assembly.md)
- [Engineering/procurement handover](../docs/workflows/engineering-procurement-handover.md)
- [Project documents](../docs/workflows/engineering-project-documents.md)
- [Project required vendor documents](../docs/workflows/engineering-project-rvd-requirements.md)
- [Supplier document uploads](../docs/workflows/engineering-supplier-document-uploads.md)
- [As-built handover](../docs/workflows/engineering-as-built-handover.md)
- [Autodesk Vault 2027 — Open files and latest-dependency behavior](https://help.autodesk.com/cloudhelp/2027/ENU/Vault-Essentials/files/GUID-5BCDD9A4-8A2A-489E-9C02-4C51F6065E9D.htm)
- [Autodesk Vault — revisions, recorded component revisions and bias](https://help.autodesk.com/cloudhelp/2026/ENU/Vault-General/files/GUID-1FAD3749-175C-485F-A09E-41EA5D41E5CA.htm)
