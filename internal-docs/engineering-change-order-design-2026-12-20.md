# Engineering change order (ECO): design draft

Planning only, 20 December 2026. No implementation.

## Problem

When a design changes after release for manufacturing, or after a FAT, MatStream has the pieces to make a new version and revision (version history, **Change Revision**, Released → Work in Progress) but nothing that records *why* the change is made, *what it affects* or *what happens to each affected record*. Release pins the engineering version on the project BOM position, so running Production Orders, material requirements, PO lines and issued drawing packages keep the old snapshot. That protects them, but nobody is told they are now out of date.

## Principles

- **Reuse existing storage and mechanisms.** ECOs are ordinary entities, properties, links, lifecycles, criteria and automations. No new action engine (the earlier category action engine was removed on purpose) and no new tables in the first phase. The one schema change is a new column for the rule-check criterion (see [Customer approval](#customer-approval)).
- **Requesting an ECO moves the changed item to a pending state (default), and this is configurable.** The item stays on its own lifecycle and moves to a state with the business role **Change Pending**. Administrators can switch this off so the item stays Released. See [Item handling while an ECO is open](#item-handling-while-an-eco-is-open).
- **The ECO proposes, people decide.** The impact scan lists affected records and suggests dispositions. It never edits running production. Prefer a simple workflow in which the engineer makes and records decisions. Use clear warnings, a checklist and manual retries; add automation only where it clearly saves effort.
- **Every setting is administrator-configurable in the application UI**, and Setup reruns preserve customizations (per AGENTS.md).

## First release: simple start

Added 20 December 2026. The sections below cover more than the first release should build. Rule for the cut: **start with the simple, easy-to-understand solution; everything stays configurable through the existing admin screens; add a new setting only where two companies would plausibly choose differently.** Advanced cases are deferred, not designed away.

**In the first release**

| Piece | Kept simple as |
|---|---|
| ECO and ECO Line | Two categories, two short lifecycles (ECO: Requested → Impact Review → Approved → Closed, plus Rejected; Line: Open → Dispositioned). The full design adds *Implementing* and *Cancelled* states, which the first release can leave out. All editable in the normal editors. |
| Header fields | Reason, Description, Requested by, **Impact reviewed** (yes/no, initially No), Verified by, **Customer approval** (one list: Not required, Awaiting answer, then the return codes; see [Customer approval](#customer-approval)), and an optional **External change reference** (for example a Vault change order number). No class, cost or schedule fields yet. |
| Project and Library item | Both required, as decided. |
| Change Pending | One setting: move the item to Change Pending on request (default) or leave it. No second setting; if the lifecycle has no such state the request continues with a warning. |
| Impact scan | One button, **Add affected records**. Walks the ECO's **project** only: project positions of the item and the Production Orders, MRs and PO lines made from them. One default disposition (*Review*) for every line; the person chooses. No suggestion-rule table, no stock, no transmittals, no other-project handling. |
| Disposition | One editable list: Use as is, Rework, Scrap, Amend or cancel order, No action. |
| Cut-in | One field on the line, same list idea: Re-pin to new version, Use as is, Not applicable. |
| Approval | Lifecycle criteria, all of which must pass: Impact reviewed = Yes, all ECO lines Dispositioned (scope the child check to the ECO Line category), and one **rule check** on Customer approval: *Not required* OR *A* OR *ACC*, built with the same rule builder as Filter Folders (a new generic criterion type; see [Customer approval](#customer-approval)). |
| Customer approval | The existing Document Control flow, no new engine: a seeded print template and a **Generate change notice** action make the notice, the engineer sends it with **Add to Distribution Channel**, records the answer with **Record return**, and sets **Customer approval** on the ECO. |
| Closure | One property check: Verified by set. By setting it, the engineer confirms the agreed work is complete, including any manual item-state correction. No separate execution lifecycle for lines or automatic completion checks. |

**Engineer confirmations.** Before approval, the engineer sets **Impact reviewed** to Yes after checking the affected records, adding or removing lines as needed and choosing dispositions. A review may legitimately have no lines. Running the scan is optional; the confirmation is the approval requirement. If records change afterwards, the engineer decides whether to scan again or revise the decisions. There is no automatic invalidation or completeness tracking. The property, its label and its approval criterion are editable in the normal administrator screens.

**Make project-specific** is a separate, later piece (it is useful without ECOs). Its first version is the simple one: the preview with Copy / Reuse / Replace / Exclude per row, adoption of Reuse rows, detach of the rest, and the name pattern. No quantity-change automation beyond what the reconcile already does.

**Deferred (kept in this document for later, not built first)**

- Resolution property and the project-only path from within an ECO.
- Effectivity basis, From/To, Effective from and Target version beyond the single Cut-in field.
- Serial units, Serial tracked flag, genealogy, automatic unit creation.
- Impact-scan suggestion rules, the scan settings form, other-project summary or lines, stock and transmittal scanning.
- FAT punch items, automatic customer-approval wiring from the client's response (the field and gate stay in the first release; see [Customer approval](#customer-approval)), class, cost and schedule fields.
- Automatic re-pin of Draft orders and NCR proposals from lines.
- Anything beyond the plain Vault reference field: reacting to a new released revision, reading Vault change-order status (see [Autodesk Vault change orders](#autodesk-vault-change-orders)).

When one of these is needed in practice, it is added to the same categories and lists without reworking the first release.

## Model

The model below is the **full** design. Read it together with the cut above.

Seeded by a new Setup Wizard option **Engineering Change**. Names below are defaults; the administrator can rename or change all of it.

| Piece | Kind | Purpose |
|---|---|---|
| **Engineering Change** | Category + lifecycle | The header record. Numbered through the existing numbering configuration. |
| **Engineering Change Line** | Category + lifecycle | One line per affected record, created by the impact scan or manually. Holds the disposition. |
| **Project** | Required. Owner project of the ECO (the existing owner-project mechanism if it fits, otherwise an Association link) | The project whose records the ECO assesses and whose order the change is made under. The ECO is shown in the project. |
| **Library item** | Required. Association link ECO → Library definition, with the version it was requested against | The shared definition that changes. The ECO is shown on the item's own **Engineering Changes** tab, listing its ECOs across all projects. |
| **Source** | Association link ECO → record | What triggered it: FAT finding, NCR, client comment, internal improvement. |
| **Origin** | `GeneratedFrom` link | Traceability to the exact released item version the change started from. |

### Engineering Change properties (all editable)

Reason (list), Resolution (list: Revise shared item, Make project-specific), Description, Requested by, Impact reviewed (yes/no, initially No), Class (list), Customer approval (list, seeded with Not required, Awaiting answer and the Document Control return codes A, ACC, NA, NR), External change reference (text), Cost impact, Schedule impact, Effective from (date, optional; see [Effectivity](#effectivity)), Verified by / Verification date / Evidence confirmed (same property-check closure pattern as the existing comment-resolution workflow).

Reason defaults: Design error, Customer request, Supplier or material issue, Process improvement, FAT finding.

### Engineering Change Line properties

Affected record (reference), Version pinned at scan time, Quantity affected, Disposition (list), Cut-in (list), Target version, Effectivity basis / from / to (see [Effectivity](#effectivity)), Owner, Cost, Note.

Disposition defaults: Use as is, Rework, Scrap, Return to supplier, Amend or cancel order, Cut in at order, No action.

## Lifecycles (administrator-editable)

**Engineering Change Lifecycle:** Requested *(initial)* → Impact Review → Approved → Implementing → Closed *(final)*, plus Rejected and Cancelled. Reject and send-back transitions are included.

| Transition | Criteria (existing check types) |
|---|---|
| Requested → Impact Review | Property check: Reason, Description set; Project and Library item set |
| Impact Review → Approved | Property check: **Impact reviewed = Yes**. **All children are Final**, scoped to the **Engineering Change Line** category, with line state *Dispositioned* marked final, so no ECO line is left without a decision. One **rule check** on **Customer approval**: equals Not required OR equals A OR equals ACC |
| Implementing → Closed | Property checks: Verified by, date, Evidence confirmed. **Has no open tasks** |

**Engineering Change Line Lifecycle:** Open *(initial)* → Dispositioned *(final)*. Dispositioned means the engineer has decided what to do; it does not mean the work has been executed. The line remains a checklist after approval. **Verified by** on the header confirms completion in the first release; the additional closure checks above belong to the full design.

**Child-check scope (required technical correction).** The approval check must select the ECO Line category, rather than every structural child. A linked change-notice Document beneath the ECO must not accidentally block approval because its lifecycle is non-final. Reuse the existing child-check query with a category scope, and expose that scope in the criteria editor if it is missing. Administrators can select the line category in the UI; do not identify it by its display name in special-case code. This is a small extension of the existing check, not a new criteria engine.

Transition permissions follow the existing rule (grant administrators on every transition, then open paths to Engineering, Quality and Work Preparation groups).

## How an ECO starts

| Option | Result |
|---|---|
| **A. Create from the item** (recommended): an Actions command on a released item, like Change Revision, that creates the ECO with the item and project pre-filled and the origin version linked | Item moves to Change Pending (default). Works for FAT findings too. |
| B. Create from scratch in the ECO category and pick the project and item | Same, one step more. The item moves when the ECO is saved with both set. |
| C. Lifecycle switch from the Released state to a separate ECO lifecycle | Not used by the seed. A switch replaces the item's whole lifecycle, which is more than this needs. The pending state below does the job within the item's own lifecycle. An administrator can still configure a switch. |

**Project context.** Started on an item beneath a project in Explorer (an occurrence), the command pre-fills both the project and the item's Library definition. Started on the Library item, it asks for the project, which is required. Several items changing for the same reason means several ECOs, which can reference the same Source.

## Item handling while an ECO is open

### Setting

An administrator-editable setting on the **Create engineering change** command's configuration form:

| Setting | Values | Default |
|---|---|---|
| Changed item on request | **Move to Change Pending** / Leave unchanged | Move to Change Pending |
| If the item's lifecycle has no Change Pending state | Continue and warn / Block the request | Continue and warn |

Each lifecycle designates its pending state through the existing **State business role** field (select the state, set **Business role** to *Change Pending*). **Required technical correction:** add *Change Pending* to the supported role list in both `LifecycleService.ValidateStateRoleAsync` and the lifecycle state editor (`LifecycleStateGeneral.razor`). The database field is text, but the service and editor currently use fixed lists, so this needs code and UI support as part of the feature. The role is unique within a lifecycle, like the other roles, so renaming the state does not break the behavior.

### Seeded configuration

The Setup option adds a **Change Pending** state to the seeded Definition Lifecycle (non-final, business role Change Pending) with transitions Released → Change Pending, Change Pending → Released and Change Pending → Work in Progress. Transition and state permissions are seeded for administrators and engineering groups. Existing lifecycles are not changed on rerun; an administrator adds the state to other lifecycles in the Lifecycle Definitions editor.

State permissions on Change Pending default to read-only for most groups, so nobody edits the item while the change is being reviewed.

### What happens to the item

| Event | Item |
|---|---|
| ECO requested | Released → **Change Pending**. This creates a new version, because the released version is frozen, so the released version stays intact and pinned references to it are unaffected. |
| ECO approved | Change Pending → Work in Progress (existing new-revision cycle). Engineer revises and releases again. |
| ECO rejected or cancelled | Change Pending → **Released**. This is a new version with the same content as the released one, and the revision label is unchanged. |
| Another open ECO, in this or any other project, already names the item | Show a warning with the other open ECOs and the current item state; allow the engineer to continue and coordinate the work. Do not move an item already pending or in Work in Progress back to Change Pending. When this ECO is rejected or cancelled, return the item to Released only if it is still Change Pending and no other open ECO names it. Approval moves a pending item to Work in Progress; if it is already there, no move is needed. Other states are shown for the engineer to resolve through normal Change State. No approval block or automatic rebasing. |

The item moves through the normal Change State code, so permissions, criteria, history and events apply as usual. If a move fails on request, approval, rejection or cancellation, show the error, the saved ECO state and the actual item state. The saved ECO or its transition may remain in place; do not report the item move as successful. The engineer corrects the cause and retries through the ordinary Change State command. If the item is already in the intended state, no retry is needed. Closure verification includes checking the item state. No recovery engine, automatic retry or transaction spanning both records is required.

### Consequences to know

- Pending is **not** final. Criteria such as "All children are Final" on a parent will fail while a child is Change Pending, which stops new releases of assemblies containing an item under change. This is intended. Parents already released keep their pinned child versions.
- Project positions already pinned to the released version keep it, and so do Production Orders and drawing packages already issued.
- Library BOM rows that *follow latest* will show the pending version, with the same content as the released one.
- **The item is shared, the ECO is not.** Moving a Library item to Change Pending affects every project that uses it: new releases containing it are blocked everywhere, while existing pinned positions are untouched. The ECO's request screen shows how many other projects use the item and warns before the move. An administrator who does not want that can set the item handling to *Leave unchanged*.
- Because the transition rules are ordinary lifecycle configuration, an administrator can allow other paths out of Change Pending, such as to Obsolete.

## Impact scan

The first release is the **Add affected records** button described in the cut above. The full design is an **Evaluate impact** step on Requested → Impact Review (a feature automation with a configuration form, like the existing parameterised automations). Starting from the ECO's Library item, it walks the **ECO's project**:

1. Where-used parents and the project BOM positions whose definition link points at the item (any version, shown with the version each is pinned to).
2. Records created from those positions: Production Orders and material requirements (`GeneratedFrom`, `RequirementSource`), PO lines (`FulfillmentLink`), receipts.
3. Issued transmittal document lines pinned to the old drawing version.
4. Stock on hand for the item revision.

It creates one Engineering Change Line per affected record with the version pinned and a suggested disposition, from an administrator-editable rule table keyed on the record's category and lifecycle state (for example Production Order in Draft → *Cut in at order*, PO line Issued → *Amend or cancel order*, stock on hand → *Rework*). Re-running the scan adds new lines and leaves decided ones untouched.

**Other projects.** The scan is bounded to the ECO's project. Other projects that use the item are counted in a read-only summary on the ECO (project, position, pinned version, order state) and get no lines or dispositions. An ECO in each of those projects handles them. The administrator can switch the summary off, or choose to generate full lines for other projects (default: summary only). Stock on hand is workspace-wide, because it is shared.

**Scan settings (new administrator UI, part of the feature):** other-project handling, categories included, link types followed, depth, whether stock and PO lines are included, and the suggestion rules. These live in the automation's parameter form, not in code.

## Implementation after approval

- Phase 1 is manual and guided: the Approved transition attempts to move the changed item Change Pending → Work in Progress through the existing transition, the engineer makes the change and **Change Revision**, and releases again through the normal lifecycle. Failed item moves are handled as described above. Dispositioned lines remain the engineer's checklist; no extra execution state is introduced.
- Draft Production Orders and unreleased project positions can be re-pinned to the new version. In Progress orders are never changed automatically; their disposition records the person's decision to rework, scrap or continue. Any agreed action is completed manually and covered by the engineer's closure verification.
- Rework or scrap of physical parts uses the existing non-conformance and replacement workflow, linked from the line.
- Customer approval where required goes through Document Control channels and return codes (see [Customer approval](#customer-approval)).
- Re-pinning Draft orders and positions is done by hand in the first release, using the line's Cut-in field as the checklist.

## Effectivity

Effectivity answers "from which unit does the change apply?" MatStream has no serial or lot tracking today and will need it. The ECO must work now and not have to be reworked when serials arrive, so effectivity is stored as a small structured rule instead of free text.

### The rule (on each Engineering Change Line)

| Field | Values (administrator-editable lists) |
|---|---|
| **Cut-in** | Re-pin to new version, Rework to new version, Use as is, Not applicable, From effectivity point |
| **Target version** | The version the record moves to. Empty until the change is released. |
| **Effectivity basis** | **Order** (default), **Date**, **Serial** |
| **From / To** | Text. For Order, an order or position reference. For Date, a date. For Serial, a serial number or range. |

The ECO header carries an optional **Effective from** date, the planned release.

### What is enabled when

- **Now:** Order and Date. A Production Order or project position is "effective" for the version it is pinned to, so cut-in means re-pinning it, or leaving it on the old version.
- **Serial:** the basis is present in the list but **disabled until serial tracking exists**. Enabling it is a setting, not a code change to the ECO. Until then, the free-text From/To keeps whatever a person types, so nothing is lost when serials arrive.

### What serial tracking will have to provide for this to work

These are requirements the ECO places on the future serial design, which is a separate piece of work:

1. **A unit identity**: every produced unit gets a serial, created when production output is recorded.
2. **An as-built record per serial**: the definition version, project and Production Order it was actually built at. This is the ground truth an effectivity rule is checked against.
3. **A way to evaluate a rule**: given a serial and a rule (Serial range), which version applies. This should be one query, not logic scattered across the UI.
4. **Serial-aware dispositions**: "units 1–3 use the old design, unit 4 onwards the new one" must be expressible as separate lines of one ECO, each with its own range and target version.
5. **Retention**: a serial's as-built record is never rewritten by a later ECO; a later change adds to its history.

### First step: serial units as an ordinary category

Decided 20 December 2026: serial numbers for our own components are **one global sequence**. The first step uses existing mechanisms only.

| Piece | Design |
|---|---|
| **Opt-in per item** | Serial tracking applies only to items marked **Serial tracked**: a yes/no property on the item definition, assigned to the categories whose products may need it. Its default value is set per category in the category's property settings, so an administrator can make a whole family tracked or untracked and still override single items. Items without the flag never get serial units and never offer serial effectivity. |
| **Serial Unit** | Occurrence category, seeded by the Setup option and fully editable. |
| **Numbering** | Its own scheme, default template `SN-{000000}`. **No year token**, so the counter never resets and numbers stay comparable and unique for the life of the workspace. Six digits by default; widen it deliberately, because a longer number runs past a Number Format mask unformatted. |
| **As-built record** | The unit is a **structural child of the Production Order** that built it, so the order (and the item version it is pinned to) is the as-built record. **The unit gets no definition link.** (Corrected 20 December 2026: the first draft pinned a definition link on the unit; the existing linked-output code says a definition link on an output record would double-count demand in project planning.) Later rework adds a new version of the unit; the original entry stays in its history. |
| **Display** | A **Uses** tab on the Production Order (units it produced), with a New action for the Serial Unit template. This is how inspection records already hang under an order. Because the unit has no definition link, **Where Used on the item does not list units**; it lists orders, and the units are under them. |
| **Lifecycle** | Short and editable, for example Built → Shipped, with state permissions making a Built unit read-only to most groups. |
| **ECO link** | Serial From/To on an Engineering Change Line become **references to Serial Units** (a picker) instead of free text, once the category exists. The basis *Serial* is enabled by an administrator setting, and is **offered only when the line's item is Serial tracked**. For untracked items an ECO line uses Order or Date, which is the normal case for one-off project work. |

Range comparison: with a fixed-width, non-resetting global number, comparing the text of two serials is the same as comparing their creation order. If the width is ever changed, ranges across the change need a numeric sequence property; that is why the setting warns about it.

### Not part of the first step

- **Automatic creation** of units. The Uses-tab New action is manual. A later automation on a production transition would create one unit per produced piece **only for Serial tracked items** and skip the rest silently, with the skip shown in the run result.
- **Per-item or per-project sequences.** A global sequence was chosen; per-item would mean one category and scheme per product family.
- **Installed-in genealogy** (which unit sits in which parent unit), and enforcement that a unit is installed in only one parent.
- **Stock ledger integration** for serialised stock.
- Anything about serial numbers of purchased components.

### To verify

Traced 20 December 2026 (code and admin docs read, nothing run):

- **Serial tracked flag with a per-category default: supported, one gap.** A category's property assignment has a default value (`CP_DefaultValue`), and the value resolves as stored value, then category default, then the property's initial value in the services that read it (for example the production completion and as-built handover queries). The UI also receives the default. **Not verified:** whether the criteria (property check and rule check) and the ECO's "offer Serial basis" check read that fallback or only stored values. Until checked, an item that has never been saved with the flag may read as empty.
- **Limiting New to tracked items: not possible with a filter, and not needed first.** The Uses-tab New action offers occurrence templates chosen in the tab's Filter and cannot look at the item. **Decision for the first step:** no hard enforcement. A unit for an untracked item is harmless; the flag only decides whether an ECO line offers the Serial basis. A rejecting criterion can come later if people create units by mistake.
- **No pinned definition link or GeneratedFrom link is needed on the unit.** The structural parent link gives the order, and the order carries the pinned item version. So neither link needs new code. For the New action to create the unit under the order, the tab relationship is *Structural children / BOM* with the Serial Unit as occurrence category; the existing inspection-record code creates records the same way. The only addition needed is the Setup seed.
- **Number uniqueness: per scheme, not per workspace.** The admin documentation says each scheme has its own counter and that categories sharing a scheme share a counter; it states no cross-scheme uniqueness check. So uniqueness rests on one category using one scheme with a prefix no other scheme uses (`SN-`). The seed also sets **Range end** to 999999 so the counter warns before it outgrows six digits, and leaves Number Format empty.
- **Still to test:** that a unit's number is generated at New (the scheme is applied on creation per the docs); and that a Uses tab on the Production Order category lets a user without wider grants create units.

### Out of scope

- Design of serial tracking beyond the first step above, its tables or its stock ledger interaction.

## Make project-specific (project-only change)

A command on an item in a project, usable on its own and from an ECO. It turns the project's use of a shared Library item into a project-specific copy, so a change affects that project only.

### What already exists

| Need | Existing piece |
|---|---|
| Copy a definition as a new variant, with fresh BOM-position entities and a **Copied From** link to the exact source version | Copy Structure (Copy, Reuse, Replace, Exclude per row; **Copy branch**) |
| Library item owned by one project, hidden from the general Library, returnable | **Make project-specific…** / **Return to Library** |
| Name carrying the project number, for example `12345-C-001` | Documented naming suggestion; Inventor matches drawing PDFs by file name |
| Independent copy of a document, with its own stored file | Copy Structure, documents |
| Re-point an occurrence at another definition, with a version-conflict dialog | **Link Definition**, `DefinitionLinkOverrideDialog` |
| Keep a project row that was ordered against when its Library line disappears | The *orphaned* row behavior |
| Copy-on-write of an inherited BOM line into a project-owned line | Project line copies |

So the parts exist. What is missing is one command that combines them **without disturbing the project records that already exist**.

### The gap, traced

Read from `20260927_project_line_copies.sql`, `20261117_explorer_current_definition.sql`, `ProjectLineCopyService.cs` and `SqlEntityRepository.CopyStructure.cs`.

**How a project row is tied to the Library today**

- A Library definition's BOM is a set of **line entities** (BOM positions), linked to the definition (link type 1). Each line has its own definition link to the part it stands for.
- When an assembly occurrence is expanded in Explorer, each line shows up as an *inherited* row (link type 2) with `EL_DefinitionSourceLinkID` pointing at the Library link. Nothing project-specific hangs off an inherited row.
- Any real work on a row (state change, edit, revision, release) first turns it into a **project copy**: a new project-owned entity, recorded in `tbl_ProjectLineCopy` as (assembly occurrence, `PLC_SourceLineEntityID`, `PLC_SourcePartEntityID`, `PLC_CopyEntityID`). The state-change code does this at the write boundary.
- **Material requirements, POs, receipts and stock reference the copy entity** (the `RequirementSource` link points at `PLC_CopyEntityID`), never the Library line. Copy Structure refuses to copy procurement, stock or time records for the same reason.

**What goes wrong with the plain approach**

Copy Structure gives the variant *fresh* line entities. If the occurrence is simply re-pointed at the variant, the reconcile job (queued by a trigger on definition-link changes) looks for each active project copy's `PLC_SourceLineEntityID` under the new definition, finds nothing, and **detaches** the copy with reason "removed". It then moves the copy entity out of the assembly into the assembly's parent folder. The MR/PO links survive, but the rows leave the BOM and a second set of inherited rows is created for the variant. That is the failure to avoid.

**The fix: remap before the reconcile runs**

The reconcile only compares `PLC_SourceLineEntityID` (and the part) with the occurrence's current definition. So adoption is a remap of those two columns, inside the same transaction as the copy and the re-point. The reconcile then finds every line and has nothing to detach.

### Adoption algorithm

One transaction, serializable, under the same `entity-hierarchy:{workspaceId}` lock the project-line-copy code uses. For the occurrence O being converted, definition D, variant D′:

1. The copy step returns its **line mapping**: for every source line `L` of D, the new line `L′` of D′ (and the part `P′` it points at). Copy Structure creates these entities already (`createdDefinitions` and the new BOM lines) but does not return the pairs; it must. The mapping is never guessed from names or parts.
2. **Re-point O's definition link to D′ in the same transaction, on a new occurrence version that the command creates itself.** Older versions keep their link to D, which preserves the source snapshots Production Orders and issued records refer to. See [Re-point write path, traced](#re-point-write-path-traced): the existing write path cannot be called as it is.
3. For each active `tbl_ProjectLineCopy` row of O, decide by its source line `L`:

| Row in the preview | Update | Result |
|---|---|---|
| **Reuse** (same part) | `PLC_SourceLineEntityID = L′` | Row stays in the assembly with MRs, POs, receipts, stock and state. Quantity and unit sync from L′ as the reconcile already does. |
| **Copy** the part (new part P′) | Not adopted automatically. Existing MRs and POs are for P | The old row is detached by the existing reconcile, flagged, and appears as an ECO line needing a disposition. A new row for P′ is materialised. |
| **Replace** with another item | As Copy | As Copy |
| **Exclude** | None | Detached as "removed" by the existing reconcile, with its history. ECO line. |
| Not in the mapping at all (stale row) | None | Listed in the preview as "will be detached", never silently moved. |

The 3" → 4" flange example is the *Replace* row: the PO already placed for the 3" flange must be a visible decision, not silently re-attached to a different part.

4. Mark O's placement paths dirty so the children re-expand. Because the active copies now point at lines of D′, the Explorer materialisation skips them (it excludes any line with an active project copy) and the old inherited rows are removed.
5. Nested sub-assemblies: a reused sub-assembly needs nothing, because its own copies are keyed to its own definition. A *Copy branch* sub-assembly repeats steps 2 and 3 for that child occurrence.
6. Commit. The triggers queue the reconcile, which now sees a consistent state.

### What the preview must show

Per child row: current state, MR/PO coverage and the outcome from the table above (**Stays**, **Detached, needs disposition**, **Not mapped**). The command refuses if any row's outcome cannot be determined. An administrator-editable setting can require that no row be *Detached* without an ECO.

### Drawings beneath the assembly

Read from `DrawingDocumentPublishService`, the Inventor BOM documentation, the reissue workflow and the project-line-copy code.

**How a drawing is attached today**

- A drawing is a separate **Library Drawing document** (definition family, direct file attachment allowed). The Inventor publisher matches it by **category and file name** and adds a new version when the same name is published again.
- It is attached to its assembly as an ordinary BOM-child link on the definition (quantity 1), so it appears beneath the assembly in Explorer as an inherited row.
- It is **not** a BOM position and has no project copy. The reissue workflow confirms that a drawing shown under an inherited assembly "is still the shared Library drawing". Project line copies exist only for BOM lines, so a drawing never has a `tbl_ProjectLineCopy` row and nothing project-specific hangs off its inherited row. Issued Transmittals pin the document version itself.

**What this means for Make project-specific**

- **Nothing to adopt.** The remap in the adoption algorithm ignores drawings.
- **They are handled by the preview**, like any other row: *Copy* creates an independent Library Drawing (own stored file, project-owned), *Reuse* keeps the shared drawing linked to the variant, *Exclude* drops it. Default for drawings: Copy for the assembly's own drawing, Reuse for drawings of reused sub-assemblies.
- **Old rows disappear from the project view.** After the re-point the occurrence follows D′. Its inherited rows are rebuilt from D′; the rows inherited from D are removed from the project's cache (or flagged orphaned if the link is pinned). The shared drawing itself and every issued package keep pinned versions.
- **Name pattern.** The drawing's default name is the variant's name plus `.pdf` (for example `2026.001-ITM-00006.pdf`). Publishing from Inventor looks up the parent by part number and the drawing by file name, so a project-specific model published under part number `2026.001-ITM-00006` finds the variant and its drawing and adds a **new version**, instead of touching the shared item. The naming pattern for the variant and its drawings is therefore one setting, and it must match the company's Inventor part-number convention.
- **A copied drawing is not yet a new drawing.** It starts with a copy of the old PDF, in the **initial lifecycle state** (as decided for the variant), so it cannot be mistaken for a released revision. When the command runs from an ECO, the impact scan adds a line *Replace PDF* for every copied drawing; run on its own, the result report lists them. Engineering publishes the new PDF from Inventor; the version history keeps the copy.
- **Copying only helps PDFs.** Native Inventor files carry references that MatStream does not rewrite (the existing Copy Structure warning). The first release copies PDFs; native files stay in Vault.
- **Name collisions.** A Library document with the target name may already exist (for example after a retry). The preview shows it and offers *Reuse existing* instead of creating a second one.

**To verify in a test:** that the project-line-copy code never creates a project copy for a document row (the documentation says so; only the plan-building part of the code was read); and that the Inventor publisher resolves the variant by part number as described.

### Re-point write path, traced

Read from `EntityService.LinkOccurrenceToDefinitionAsync` (`EntityService.Update.cs`), `SqlEntityRepository.LinkOccurrenceToDefinitionAsync` (`SqlEntityRepository.Explorer.cs`), `PinDefinitionLinkAsync` (`SqlEntityRepository.cs`) and `CloneLinksToNewParentVersionAsync` (`SqlEntityRepository.Versioning.cs`). Not exercised by a test.

**What the existing path does** (the Link Definition command)

1. Service: checks modify permission on the occurrence and read permission on the definition, then calls `VersionEntitiesForPropertyWriteAsync`, which creates a new occurrence version **only if the category's version policy says so** (policy *No versioning*, or *Daily* within the same day, creates none).
2. Repository, in its own transaction: checks the target is a Definition-family entity. If the occurrence's latest version is **frozen**, it creates the next version; **otherwise it edits the latest version in place**. It deletes the occurrence's definition link (rows scoped to that version, or unscoped legacy rows), inserts a new one (`FollowLatest`, quantity 1, no pin) and marks the occurrence's placement paths dirty so children re-expand.
3. Service afterwards: re-syncs required vendor documents to the new definition version, copies the definition's standard routing to the occurrence once, completes the current state and queues planning invalidation.

**Why it cannot be used as it is**

- **History can be rewritten.** A position that is not frozen (for example released to production but not in a final state) and whose category policy creates no version is edited **in place**. The version a Production Order was created from would then point at D′. The command must always create the new occurrence version itself and re-point on that.
- **Older versions are safe once a version is created.** `CloneLinksToNewParentVersionAsync` first stamps any unscoped link onto the old version, then clones links to the new one, so the old version keeps its link to D.
- **No joining transaction.** The repository method opens its own transaction and has no overload taking a transaction scope (unlike `PinDefinitionLinkAsync`). The command needs a scope-taking variant so the copy, the remap and the re-point commit or roll back together.
- **The new link is unpinned.** It follows D′'s latest. If the position was pinned at release, the command must pin it again to D′'s version 1 through `PinDefinitionLinkAsync` (which refuses to move an existing pin to a different version, so it runs once, right after the re-point).
- **Permissions apply to the occurrence.** The modify guard includes lifecycle state permissions, so a position in a locked state cannot be re-pointed by an ordinary user. Who may run Make project-specific is a deliberate setting, not an accident of state permissions.
- **Required vendor documents** follow D′ through the existing sync. To check in a test: that they do what is wanted for project-specific drawings.
- **Routing copy: traced below. The command does not run it.**

**Routing copy ("copy standard routing once")**

Read from `CopyStandardRoutingOnceAsync` (`EntityService.InsertFromLibrary.cs`) and `SqlTaskPlanRepository.GetRoutingItemsAsync` / `RecordRoutingCopyAsync`.

- A definition's routing is a set of **Task and Service child entities** linked to it structurally. When an occurrence is linked to a definition, each step is copied onto the occurrence as a real task (hours, duration, sequence, constraints, assignee). `tbl_StandardRouteCopy` records (host occurrence, source step, copied task), so a step is copied only once per occurrence.
- On a re-point to D′ the step list of D′ is compared with those records:
  - **D′ has no routing items:** nothing happens. The occurrence keeps its tasks.
  - **D′ reuses D's step entities:** their source ids are already recorded. Nothing happens.
  - **D′ has copied steps (new ids):** each is matched to an existing project task with the same category behavior, definition and name (case-insensitive), one to one, and recorded as its source. No duplicate. Only steps that are **new or renamed** create new tasks.
- It is **additive only.** It never updates a task's hours, never removes a task, and never touches progress. A step whose hours changed in the variant does not change the project task. A step removed in the variant stays as a project task.
- Its writes go through the task factory and several repository calls with their own transactions, so it cannot join the adoption transaction.

**What Copy Structure does with routing steps** (read from `GetCopyStructureChildrenAsync` and `ExecuteCopyStructureCoreAsync` in `SqlEntityRepository.CopyStructure.cs`)

- Library copy lists a definition's structural children that have a definition link to a Definition-family category. A routing step **without** a definition link is silently left out, because the query requires one. Whether the seeded Task and Service steps have one (the routing query treats the link as optional) is not verified.
- Every row it does list becomes a **new occurrence entity** under the new parent, whatever the action. So in D′ the step entities **always have new ids**, so the "same source id" shortcut in the routing copy never applies.
- That decides what the routing copy's name matching does, per action:
  - **Reuse:** same definition, same name, so it matches the project's existing task. No duplicate. (Assuming the occurrence name equals the definition name, which is how Copy Structure names it.)
  - **Copy or Replace:** a different definition, so no match, so a **duplicate task** would be created if the routing copy ever ran against D′.
- Library copy has no Task or Service filter of its own (the never-copy list applies to Explorer copy). Task plan fields (hours, duration, assignee) live on the step's version and are cloned only in the Explorer path, so a Library-copied step's hours depend on the cloned property values; to verify.

**Consequences for the design**
- The command never runs the routing copy, so no duplicates arise from it. A later *Link Definition* or *Insert from Library* on the same occurrence would run it, and could add duplicates for Copy and Replace steps.
- The preview defaults Task and Service rows to **Reuse**. Choosing Copy or Replace for a step shows a warning: "project tasks already exist for this step; a later re-link may add a duplicate."
- The preview lists routing steps in their own group, with the differences from D (added, removed, renamed, changed hours), so a person can adjust the project's tasks by hand.

**Decision for Make project-specific:** the command **does not copy routing**. The preview shows routing differences between D and D′ (added, removed, renamed, changed hours) as information, and the impact scan lists them as ECO lines for a person to act on in the project's tasks. This keeps the command atomic, adds nothing silently and loses no progress. Adding a setting to copy new steps automatically can come later.

**Conclusion:** adoption is feasible with one new scope-taking overload for the re-point and an explicit new occurrence version. No change to the existing Link Definition command is needed.

### Quantity changes on adopted rows

Read from `ProjectLineCopyService.ReconcileAsync`, `ProjectLineCopyReconcileJobService` and `FeatureAutomationDispatcher.HandleCreateMRAsync`; not yet exercised by a test.

After adoption the reconcile compares each project copy's quantity and unit with its new source line and **overwrites the project row from the line**. A decrease changes only the row. An increase also asks for a material requirement, using the MR category of the row's existing MR, with the default Shortage demand mode. What follows depends on the row's state. Example: tees go from 3 to 4.

| State of the existing row | What the code does | What is left for a person |
|---|---|---|
| No MR yet | Row becomes 4. The MR is created at 4 on release. | Nothing |
| MR open (not yet on a PO) | Row becomes 4. The open MR is **reused and keeps the buyer's quantity of 3**; amendments are made in the normal MR editor. | Amend the MR to 4. Until then the row and the MR disagree. |
| MR ordered (a PO line fulfils it) | Row becomes 4. Planning is recalculated and, if it shows a net shortage, a **new MR for the shortfall (1)** is created. If planning has no result for the row and an MR already exists, **no MR is raised** and the skip is only logged. | Check that the extra MR exists; order one more or amend the PO. |
| Received or issued | As ordered. The PO and stock are untouched. | Same. |
| Quantity **decreased** (4 → 3) | Row changes only. The MR, PO and stock stay at the larger number. | Cancel, reduce or reuse the surplus. |

Production Orders and issued drawings keep their source snapshots at the old quantity.

**What the design does about it**

The ECO lines below apply when the command runs from an ECO. Run on its own, the preview and the result report carry the same information.

- The preview shows old and new quantity per row and the expected outcome from the table, so nothing is a surprise.
- The impact scan creates an ECO line for every row whose quantity changed, with a suggested disposition: *Amend MR*, *Order the difference*, *Reduce or return surplus*.
- The silent-skip case is turned into a visible ECO line instead of a log entry.
- **Decided 20 December 2026: open MRs are left to the buyer.** The command never changes an MR quantity. The ECO line for an open MR names the buyer as owner, shows the new row quantity next to the MR quantity, and links to the MR so it can be amended in the normal MR editor. The agreed action remains on the checklist until the MR matches or the buyer records a reason. The line can already be Dispositioned because the decision has been made; header verification confirms completion. An administrator-editable setting to amend open MRs automatically is **not** part of this design; it can be added later if it is wanted.

### Acceptance tests to write first

- Assembly with children that have an MR only, an MR plus an issued PO, a receipt, and none. Reuse all rows: nothing detached, no duplicate rows, counts and coverage identical before and after.
- Replace one part: its old row detaches with the reason text, the new row appears, other rows unchanged.
- Exclude one row.
- Quantity 3 → 4 on a row with: no MR, an open MR, an ordered MR, and a received MR. Check the row, the MR quantities, and that exactly one delta MR exists where expected. Repeat with the planning result missing.
- Quantity 4 → 3 on an ordered row: nothing is reduced automatically and an ECO line appears.
- Production Order created before the conversion still resolves its source position version to D.
- Two projects using D: the other project's rows and pins are untouched.
- Concurrent reconcile or release during the conversion: serializable, no half state.
- Rerun after a failure: nothing partially moved.

### Behavior

Starting from the project's occurrence of ITM-00006:

1. **Preview dialog**, in the style of Copy Structure. New name defaults from an administrator-editable pattern (default `{ProjectNumber}-{Name}`, giving `2026.001-ITM-00006`). Rows are Copy, Reuse, Replace or Exclude, as in Copy Structure. Defaults come from an administrator-editable rule per category: assemblies and documents Copy, purchased parts Reuse.
2. **Create the copy** in one transaction: new definition at version 1 in its category's initial state, owned by the project, with a Copied From link to the source version. Documents get independent stored files and the project-specific name.
3. **Re-point** the project occurrence at the copy.
4. **Adopt existing children.** Child rows whose part is reused keep their entity, lifecycle state, material requirements, PO coverage, receipts and stock; only their source-line reference moves (see *Adoption algorithm*). Rows whose part is copied, replaced or excluded are detached by the existing reconcile, keep their history, and the ECO shows them as lines needing a disposition.
5. **Everything issued stays as issued.** Production Orders and material requirements keep their source snapshots. Transmittals keep their pinned documents. The shared Library item is untouched, in any state, and is **not** moved to Change Pending.
6. The occurrence now shows the copy as its Library item. Engineering changes the copy and releases it through the normal lifecycle.

### Example

ITM-00006 is Released at B/v5 and used by 2026.001 and 2026.002. 2026.001 needs a 4" flange.

- In 2026.001, **Make project-specific** on ITM-00006 creates `2026.001-ITM-00006` (version 1, in the initial state Work in Progress, owned by 2026.001) and a copied drawing `2026.001-ITM-00006.pdf`.
- The six child rows already in 2026.001, with their MRs and POs, stay exactly where they are and are now sourced from the copy's BOM. The 3" flange row is replaced by a 4" flange; the old row stays, flagged, with its PO history.
- 2026.002 still uses ITM-00006 B/v5, and nothing changed for it.

### Settings (administrator-editable)

Naming pattern, default Copy/Reuse/Exclude rule per category, which groups may run the command (a normal permission, like Make project-specific…), and the copy's starting state:

| Setting | Values | Default |
|---|---|---|
| Starting state of the copy | **Initial state of its lifecycle** / Same state as the source | Initial state (decided 20 December 2026) |
| Who may use *Same state as the source* | Group list | Administrators only |

The default matches Copy Structure and common PDM practice: a copy is a new item that has not been reviewed, so it passes through the normal release route. *Same state as the source* is for deliberate pure renames, where the content is identical. It bypasses the review gate for the copy, so it is restricted and its use is recorded in the version history and the event.

Because the copy starts unreleased, the project position cannot be released again until the copy is released. Production Orders, material requirements, POs and transmittals already issued keep their snapshots and are unaffected.

### ECO integration

The Engineering Change gets a **Resolution** property (list, editable): *Revise shared item* (default) or *Make project-specific*. With the second value, the ECO offers the command, records the resulting copy through a separate **Result item** association (the ECO's one Library item stays the original, as decided), and does not move the shared item to Change Pending. The impact scan then runs over the copy's project records as before.

### Limits to state clearly

- Copying a drawing in MatStream copies the file. References **inside** Inventor `.iam` and `.idw` files are not rewritten (the existing Copy Structure warning applies). A project-specific drawing normally has to be produced from the CAD side and published under the project-specific name.
- The project now maintains a second definition. Later Library changes do not flow into the copy. **Return to Library** brings it back as a general item.
- Sub-assemblies are reused by default. If one of them has to change, copy that branch too.

## FAT

A FAT is not modelled yet. Delivery step 4 would add a punch-item category (class A blocking, B before delivery, C later) that an ECO references as its Source. A release-to-customer rule (no open A items) would be a normal lifecycle criterion.

## Database

No new tables in delivery steps 1 and 2: ECOs and lines are entities with properties and links. Step 1 adds one nullable column for the rule-check criterion to `tbl_LifecycleStateTransCriteria` (an `LSTC_` column, as in [Customer approval](#customer-approval)), through a migration like the other schema changes. If an impact snapshot ever needs its own storage, it follows the naming rules (`tbl_EngineeringChangeLine`, columns prefixed with a unique prefix verified against existing ones, `int` identity key).

## Delivery (light, testing stage)

1. **Seed and manual ECO:** Setup option, categories, properties, lifecycles, permissions, numbering, Create-from-item command.
2. **Impact scan:** first release is the **Add affected records** button (project only, default disposition *Review*). The automation on Requested → Impact Review, its configuration form and the suggestion rules follow later.
3. **Make project-specific:** the command and its settings. It is useful without ECOs, so it can ship first or in parallel; the ECO Resolution option follows.
4. **Implementation helpers and FAT:** re-pin of Draft orders, NCR proposals from lines, punch items.
5. **Serial units** (optional, independent): the Serial Unit category, numbering scheme and Production Order Uses tab from [Effectivity](#effectivity). Needs no ECO code, so it can ship whenever serials are wanted.

Customer approval (one ECO property, change notice template and generate action, one rule check) belongs to step 1. It is seed configuration plus one generic code piece: the **rule check** criterion type with the rule builder in the criteria editor (see [Customer approval](#customer-approval)). Prove its single-entity evaluation first, because the gate depends on it.

## Open decisions

1. ~~Does the released item stay Released while the ECO is open?~~ **Decided 20 December 2026:** configurable, defaulting to moving the item to a pending state.
2. ~~Is an ECO tied to a project, to a library item or both?~~ **Decided 20 December 2026:** both. Exactly one project and one Library item per ECO.
3. ~~Can a change apply to one project only?~~ **Decided 20 December 2026:** yes, through a **Make project-specific** command on the project's item. Designed below under [Make project-specific](#make-project-specific-project-only-change).
4. ~~Is order- or serial-level effectivity needed?~~ **Decided 20 December 2026:** serial tracking will be needed but does not exist yet. The ECO is designed to be serial-ready (see [Effectivity](#effectivity)); serial tracking itself is a separate design.
5. ~~Should customer approval go through the existing client channel by default?~~ **Decided 20 December 2026:** yes, through **Document Control channels and return codes**, the flow the company already uses. The ECO holds one list field (not required, awaiting answer, or the return code), with one rule-check criterion on the approval transition; see [Customer approval](#customer-approval).

No decision is open. What remains are checks, listed next.

## To verify before building

- How Production Orders, material requirements and PO lines reference the pinned version, so the scan's traversal is exact (the link types above are from the enum and docs, not yet traced end to end).
- How existing line categories (for example MR lines) are held under their parent, so ECO lines follow the same convention.
- Whether the existing owner-project mechanism (`E_OwnerProjectEntityID` on entities) fits an ECO's required project, or an Association link is cleaner. Only the column name was seen, not how it is set.
- **Adoption** is traced from code and docs (see *The gap, traced*, *Re-point write path, traced*, *What Copy Structure does with routing steps* and *Drawings beneath the assembly*), but none of it has been run. Remaining checks: (a) that the seeded Task and Service steps have a definition link, so they appear in the Library copy tree at all; (b) that no project copy is ever created for a document row; (c) rows whose project quantity was edited locally, which the reconcile overwrites from the source line.
- **Serial units:** see the To verify list under [Effectivity](#effectivity).
- **Customer approval:** see the To verify list under [Customer approval](#customer-approval). Two items decide the plan: whether a rule can be evaluated against one entity version (the rule check is needed for the approval gate), and whether the change notice Document appears where *Add to Distribution Channel* is offered.
- **The criteria on Requested → Impact Review** say "Project and Library item set". Whether a property check or rule check can test that an owner project or an association link exists, rather than a property value, is not verified. If not, the ECO needs a property that holds them, or the criterion is left to the Create command.
- That a move to a non-final state leaves `E_LatestReleasedVerID` pointing at the released version, so "follow latest released" links keep resolving to it. Where that column is maintained was not traced.
- **Two open ECOs on one item:** verify the warning lists the other ECOs and the current item state, approval does not repeat a move already completed, and rejecting one ECO does not release an item still pending for another. Coordination stays with the engineer; no approval block or automatic rebasing.
- **Change Pending role:** verify the new supported value can be saved through the service and selected in the lifecycle editor. Both fixed lists must be updated; text storage alone is insufficient.
- **Approval child scope:** verify the selected ECO Line category is checked, a non-final notice Document does not block the ECO, and zero lines can pass only alongside the engineer's Impact reviewed confirmation. Also verify multiple final states are accepted, as allowed by `20260818_allow_multiple_final_lifecycle_states.sql`.
- The docs and code disagree on whether transition criteria are enforced. The code evaluates them (and rechecks on the server), which this design relies on.

## Customer approval

Updated 20 December 2026. **Decided:** customer approval of a change goes through **Document Control channels and return codes**, the way the company already approves documents with customers. The earlier portal and response-state variant is not used for this. The first draft's hand-set approval list is replaced.

Facts below come from code (`ReturnCodeService`, `TransmittalReturnService`, `ReturnCodeResolver`, `DocumentMembershipService`, `DocumentTransmittalSettings`, the Setup seed `TemplateSeedContext.DocumentMemberships.cs`) and the Document Control solution page. The `matstream-docs` folder has no user documentation for returns. Nothing was run.

### Two different approvals

1. **Approval of the change itself** (scope, price, delivery impact) before engineering starts. This is what the ECO's customer approval is about.
2. **Approval of the revised drawings** after engineering. This is the normal document-control submission of the new revisions through the same channel, with the same return codes. The ECO does not change it.

### What the existing Document Control flow gives

- A **Distribution Channel** per recipient (the customer), with a return period and day counting for the response due date.
- **Memberships:** a document is added to a channel from a project's Document Control folder (**Add to Distribution Channel**) and stays where it is.
- **Submission codes** (for example *FA*, for approval) on the way out, and **return codes** on the way back. Seeded return codes, all editable: **A** Accepted (100%), **ACC** Accepted with comments (75%, resubmit), **NA** Rejected (25%, resubmit), **NR** Not reviewed (0%, resubmit). The workspace list lives on the *Return Code* property definition; a channel can replace it with its own list.
- **Record return** on a submitted transmittal: per document a return code, comments, the return date and optionally the customer's commented PDFs (stored as Returned Documents under the channel). It is idempotent, checks permissions per document, keeps history in `tbl_TransmittalReturn`, `tbl_TransmittalReturnDocument` and `tbl_TransmittalReturnFile`, and can notify subscribers. The code is also written to the document's membership as a new version.
- **Resubmission** is a new transmittal. Each submission creates a membership version ("Document submitted on <transmittal>"), and the code warns when earlier submissions still await a return.

### How the ECO uses it

| Piece | Design |
|---|---|
| **Change notice** | A print template seeded with the Setup option generates a one-page PDF from the ECO header (reason, description, affected item, effect on delivery). It is attached as a **linked Document** beneath the ECO by a *Generate change notice* action. An administrator edits the template like any print template. |
| **Sending** | The engineer adds the notice (and any changed drawings) to the customer's channel with **Add to Distribution Channel**, creates the transmittal and submits it with the *for approval* submission code. |
| **Customer answer** | **Record return** on that transmittal: the return code, comments and any commented PDF are the evidence. |
| **ECO field** | One list, **Customer approval**, seeded with *Not required* (default), *Awaiting answer*, and the four return codes A, ACC, NA, NR. The engineer sets *Awaiting answer* when the notice is sent and copies the code from the return when the customer answers. The list is editable. The Create engineering change command sets *Not required* when it creates the ECO, so the field is never empty. |
| **Link to the transmittal** | An optional association from the ECO to the customer transmittal, so the ECO shows what was sent. |
| **Gate** | One **rule check** on Impact Review → Approved, built in the rule builder: **Customer approval** equals *Not required* OR equals *A* OR equals *ACC*. Anything else, including *Awaiting answer*, *NA*, *NR* and any code added later, blocks. It is an ordinary criterion in the Lifecycle Definitions editor: an administrator changes which values approve by editing the rule, or relaxes the gate by changing its severity. |
| **Resubmission** | After a code that blocks or says resubmission is required, the ECO stays in Impact Review, the notice is revised and submitted again on a new transmittal, and the field goes back to *Awaiting answer*. |

Nothing here is a new engine or a new table. The new things are the print template, the generate action, one ECO property, one rule check, and one generic code piece described next.

**The one code piece: a rule-check criterion.** Read from `LifecycleCriteriaEvaluator` and the criteria editor: all criteria on a transition must pass, and each property check names one property and compares it with one value, using one of six fixed conditions. There is no "or" and no list. A gate written as "approval not required, or the code is A or ACC" therefore cannot be built from the existing property checks.

Decided 20 December 2026: add a **rule check** criterion type that holds a rule tree built with the **same rule builder as Filter Folders** (`LibrarySearchQueryBuilder`; AND/OR groups, field, operator, values). The existing six-condition property checks stay as they are. This is not specific to ECOs: any transition in any lifecycle can use it, and it can later replace several property checks with one rule.

- **Storage:** the `PropertyFilterNode` JSON the builder already produces, in a new nullable column on `tbl_LifecycleStateTransCriteria` (prefix `LSTC_`, for example `LSTC_RuleJson`; the exact name is checked against the naming rules when it is built), plus a new criterion type value. The workspace package import must remap the property keys inside that JSON, as it already does for other JSON columns.
- **Editor:** the criteria tab gets an **Add rule check** button that opens the builder. The row shows a one-line summary of the rule in the Condition / Value column. Severity, On and Message work as for other criteria.
- **Evaluation:** a rule is evaluated against the one entity version that is changing state, before the change. The builder's rule tree is turned into SQL by the entity search today, so the first task is to prove how to evaluate it for a single version (see To verify).
- **Message:** a failed rule names the rule and shows the current value of each field it uses, for example "Customer approval must be Not required, A or ACC; it is NA."
- **Fail-closed:** a value that no branch accepts blocks. A code added to the ECO's list later stays blocked until an administrator adds it to the rule.
- **Empty values:** an empty field matches none of the equals branches, so it blocks. The Create command sets *Not required*, and an administrator may add an *is empty* branch if empty should also pass.

### Why the ECO has its own return-code field

Checked in code: whether the existing *Return Code* property could simply be assigned to the ECO category. **It cannot.** Saving it runs a resolver that requires the entity to be a document membership in exactly one configured channel, and rejects anything else ("Choose a document membership in a configured Distribution Channel"). The ECO therefore gets its own list property with the same four codes. The risk is drift if the workspace or a channel edits its return codes: the ECO's list and the codes in its criterion must be updated by hand. The later automation below removes the manual copy.

### Later, only if wanted

- **Set the ECO field automatically.** No event exists for it today: recording a return writes the code to the membership and emits an event **only when a commented PDF is uploaded** (`DocumentUploaded`). Automatic setting needs one small addition, a "return recorded" event with the code, plus a script automation on it. Not part of the first release.
- A commercial step (variation order or price change) triggered from an approved ECO, through the quotation and sales flow.

### To verify

- **Print template and PDF on the ECO category: supported.** A template can be assigned to any category, with a data map for its fields. The **Generate and Attach PDF** lifecycle automation attaches the result either as a **direct file** on the record or as a **linked Document** beneath it (the existing default). The notice must be a real Document so that it can join a channel. Header only to start: whether the data map can repeat ECO lines in a table is not verified.
- **Not verified, and the one real risk:** whether the Document created beneath an ECO appears where **Add to Distribution Channel** is offered. The command is offered in a project's Document Control folder, which shows project documents narrowed by a saved query. If the notice does not appear, the fallback is to set the owner project when it is generated, or to add the folder filter's category.
- **Channel list and ECO list must match.** A channel may replace the workspace return codes; the ECO's list does not follow it. The criterion names codes, so a channel using different codes needs the list and the criterion updated.
- **Empty and default values in the rule.** An empty value matches none of the equals branches, so the Create command must write *Not required* itself. Not verified: whether rule evaluation falls back to the category default; if it does, the seeded default would also work for ECOs created by hand.
- **Rule check: single-entity evaluation (the first thing to prove).** The builder's `PropertyFilterNode` tree (AND/OR groups nested up to eight levels, 200 nodes, leaves of field + operator + two values + ignore-case) is validated by the tree itself and turned into SQL by the entity search (operators seen include contains, not equal, is null, is empty, is not null, between). A criterion needs a yes or no for **one entity version** before it changes state. The existing path is a scoped search (`EntitySearchQuery` with `EntityIds`) over the current version. Test it with occurrences, Library definitions and the projected evaluation used for batch transitions; if it does not fit, write a small evaluator over the same tree.
- **Rule check: editors and storage (read 20 December 2026).** The criteria editor (`LifecycleStateTransCriteria.razor`) has a one-line Property / Condition / Value row with a hard-coded list of six conditions. The rule check adds a button that opens the shared builder, and the existing rows stay. `CategoryLifecycleSwitchCriteria.razor` is a second copy of that editor for category lifecycle switches; whether switches get the rule check too is not decided, and their evaluation path was not traced. Needs a new nullable column on `tbl_LifecycleStateTransCriteria` and a new criterion type value, plus validator support.
- **Workspace packages rewrite property keys.** `WorkspacePackageService` remaps `LSTC_PropertyKey` and `CLSC_PropertyKey` when a package is imported. The rule JSON holds property keys too, so it must be added to that remapping, as the existing JSON columns are.
- **No stale-notice check.** The ready-made check "Generated PDF matches saved contents" relies on consistency evidence recorded by the Transmittal generation script (per the automations admin page), so it does not apply to the ECO notice unless that is done for it too. The submission pins the Document version that was sent, so a person can compare it with the ECO; the first release leaves that to the engineer's judgment.
- Whether an approval requested after the change has already started (customer-initiated emergencies) needs a different gate. The gate is an ordinary rule check, so an administrator can relax it or lower its severity to a warning.

## Autodesk Vault change orders

Added 20 December 2026. Vault Professional has its own change orders. They complement the MatStream ECO and are not replaced by it.

### Comparison

| | Vault Change Order (Vault Professional) | MatStream ECO |
|---|---|---|
| Subject | Design data in Vault: files and items | Business impact of a design change: project, orders, MRs, POs, issued drawings |
| Workflow | A routing with roles (Reviewer, Approver), then states Create, Open, Work, Review, Approved, Closed | Requested → Impact Review → Approved → Implementing → Closed (editable) |
| Affected items | Files and items. A file can be on only one active change order; an open child on another change order can block closing a parent | Records found through the project, each with a disposition |
| Design state control | An administrator can restrict lifecycle changes so they are allowed only through a change order | The item moves to Change Pending while the ECO is open |
| Effectivity | Asked for when closing, according to the SDK sample notes | Cut-in field now; serial units later |
| Project-specific copy | None | Make project-specific |

Vault answers "may this design change and who approves it". MatStream answers "what does the change do to orders, material and delivered units".

### What exists today

MatStream's Vault integration publishes released models, drawing PDFs and BOMs on a Vault **lifecycle transition** (custom job types `MatStream.PublishReleasedModel` and `PublishReleasedDrawing`), through Job Processor. Nothing in the MatStream Vault tools uses change orders. Vault Basic users publish directly from Inventor, so the ECO must not depend on Vault.

### Integration options, simplest first

1. **Reference only (first release).** The ECO has an optional **External change reference** text field for the Vault change order number. No automation, and it works without Vault Professional. The label is editable by the administrator and can hold any other system's number.
2. **React to the release that already arrives (later).** When Vault releases the new revision, the existing publish job puts it in MatStream. A small addition could note on the ECO that a newer released version of its item has arrived, or offer a closing check such as "the item has a released version newer than the one at request". No change-order API is needed.
3. **Read Vault change-order status (only if needed).** The Vault Data API (v2) has endpoints to list and read change orders. On-premises, the Vault SDK `ChangeOrderService` and its event handlers are the other route.
4. **Create or synchronise in both directions (avoid).** Vault should own the design approval. Two-way sync is the complicated kind of solution this design is trying not to start with.

### Where the two meet in practice

- When Vault is the authority for design approval, the MatStream ECO's Impact Review step is the **impact review**, not a second design approval. Companies that do not use Vault change orders approve in the ECO. The approval criteria are ordinary lifecycle configuration, so no special mode is needed.
- The new revision still reaches MatStream through the existing release publishing. The ECO's Implementing work (re-pin, rework) starts when it arrives.

### To verify before doing option 2 or 3

- Whether the Data API can **create** change orders. The search results seen showed only read endpoints.
- Whether change-order state changes can trigger Job Processor jobs the way file lifecycle transitions do. Not confirmed.
- How the publish job could notify an ECO when it creates a new released version (the lifecycle event outbox is the likely route; not traced).
- Documentation in the search results spanned Vault versions 2014 to 2026; check the current Vault Professional help before relying on a detail.

Sources: Autodesk Vault help (Change Order Routings and Routing Roles, Create a Change Order, Change Order Administration), the Autodesk blog *Autodesk Vault Change Orders: A Quick Start Guide*, the Vault Data API v2 reference (`getchangeorders`), the Autodesk *Change Order Sample Code* post and *Autodesk Vault SDK Getting Started #4: Event Handler*.

## Source pointers

`MatStream.API/MatStream.Application/Services/Tenant/EntityLifecycleService.cs` (transitions, switches, pinning); `MatStream.API/MatStream.Infrastructure/Repositories/SqlServer/Tenant/SqlEntityRepository.FinalVersionPins.cs` (frozen versions); `MatStream.API/MatStream.Shared/Enums/EnumEntityLinkTypeId.cs`; `matstream-docs/docs/workflows/engineering-production-release.md`; `engineering-reissue-drawings.md`; `engineering-comment-resolution.md`; `engineering-fitting-replacement.md`. Customer approval: `MatStream.Application/Services/Tenant/LifecycleCriteriaEvaluator.cs` (criteria are all-must-pass, one value each), `TransmittalReturnService.cs`, `ReturnCodeResolver.cs`.
