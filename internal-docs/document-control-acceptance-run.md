# Document Control acceptance run and next-chat handover

Status: **Ready to execute; the full fresh-workspace run has not been performed.**
This document is not published by the help site. It is the next chat's executable
test plan, followed by a separate user review. The previous chat updated the help
against current source; do not report those steps as browser-tested merely because
the docs build or earlier unit tests passed.

## Objective and sequence

1. Run the entire outgoing Document Control workflow in a fresh local workspace.
2. Reproduce and fix bugs, updating Manage and help where needed. Repeat affected
   checks and record honest results, including any access/account blockers.
3. Run the supplier RVD path after Purchasing configuration is installed.
4. Present the results, then guide the user through the workflow **one step at a
   time**, showing state before consequential actions. Do not race through the
   user's review because the automated run already passed.

Use the public step sequence starting at
`docs/workflows/document-control/index.md`. This checklist supplies expected
outcomes and negative cases; it must not become a parallel contradictory workflow.

## Starting a new implementation chat

- Start from current GitHub master and create a unique branch and side-by-side
  worktrees under `D:/source/worktrees/<task>/` for every repository being edited.
  Follow all applicable AGENTS.md rules; shared checkouts remain on master.
- Read `MatStream.API/docs/category-purposes-and-workflows.md`, these user pages
  and this checklist. Inspect the current implementation before changing behavior.
- Read this plan and the workflow from current `matstream-docs` master, then use
  their copies in this chat's documentation worktree if changes are needed. Do not
  depend on the earlier documentation branch or its retired worktree path.
- Local runs use Development and existing local databases only:
  CoreDb `localhost/PMSoftware`; ContextDb `localhost/MatStream`. All worktrees
  share those databases. Announce persistent changes. Never use hosted databases
  or invent temporary databases to run this plan.
- Inspect existing app processes and ports. Do not stop another chat's app. Build
  current sources before starting and identify the served branch/worktree.
- Keep output under a task-specific `D:/MatStream-Temp/` directory; archive reports,
  evidence and recovery material under `D:/MatStream-Review-Archive/` before cleanup.

## Workspace and fixtures

Create a clearly named new test workspace, such as **Document Control Workflow Test
1**, using the next free name. Keep every existing workspace, including Document
Control Step-by-Step 3. Do not reuse its numeric IDs or assume the next project or
transmittal has the same number.

Use Setup Wizard for **Document Control Configuration and Sample Data only**.
Inspect Review before Apply. Purchasing comes later. Do not silently add Engineering,
Sales Orders, Inventory or Timesheet sample datasets to get around missing setup.
If the supplier case needs a material, vendor and PO fixture, create a small
explicitly named test fixture through the ordinary UI/configuration flow.

Prepare:

- A reservation like `<project>-CALC-001.pdf`, Description **Foundation calculation**.
- The sample Document Index output, usually `<project>-DI-001.pdf`.
- A separate File Occurrence such as `<project>-UPLOAD-001.pdf` for attachment and
  negative release checks. Keep CALC reserved through the index inclusion check;
  do not fill its file and then claim to have tested reservation-only listing.
- A test Owner who can receive tasks and a named responsible reviewer who can sign
  into the portal. Use authorised test identities; do not invent account access.
- A small valid original PDF and a clearly different marked-up PDF with visible
  test remarks. Keep hashes/copies outside repositories for evidence comparison.
- A future forecast date relative to this run, recorded in the results. Do not
  hardcode the older 4 January 2027 or 29 January 2027 expiry dates.
- An expiry after the test date and the channel's actual return-period/counting
  rule. Calculate and record the expected deadline before comparing the result.

Keep **Send email invitations** off during automated local testing unless the user
explicitly authorises the named recipients and sending. Test identity access
separately. An unavailable reviewer/CC test account is **Blocked**, not Passed;
do not bypass authentication, alter grants or edit the database to simulate success.

## Results record

For each case record: ID, Not run/Pass/Fail/Blocked, action, expected result, observed
result, record IDs/names and versions/revisions, evidence path, bug/fix commit and
retest result. Link the actual report from the handover. Never record private share
tokens, passwords or invitation URLs in public Git files.

| Case | Action and acceptance criteria |
| --- | --- |
| S01 | Create workspace and review exact wizard selections. Apply configuration/sample data once. Setup completes with no membership, category or reference errors. |
| S02 | Open project, Engineering Documents, Client and workspace Document Control. Confirm names, General-first entity dialog, assigned lifecycle and the three ribbon tabs in order. |
| S03 | Inspect seeded configuration: document Owner/release rules, automatic revision transition, review numbering, expected-review creation, Set Assignee automation, Related item/project/budget references, custom report support. Record missing configuration as a setup bug. |
| D01 | Reserve CALC PDF through New > File Occurrence; enter Description and Owner. Before upload, no actual file is claimed; inspect whether a definition exists rather than assuming it. Close unchanged shows Close; edit shows Save & Close. |
| D02 | On the separate UPLOAD File Occurrence, upload the real file through Attached File; confirm correct Library definition/category/link and view/download the actual bytes. Reopen General and verify saved description/Owner. No duplicate definition. |
| D03 | Try a disallowed extension in a configured restricted category. It is rejected with a useful message and no file/history/link loss. Keep existing files when changing future upload policy. |
| C01 | Add CALC and index to Client; repeat adding one document. Membership is reused, source occurrence preserved, no duplicate channel rows. |
| C02 | Set future Forecast Submission Date and FR; save/reopen. Distribution Channel column shows Client; add Category through shared Column Chooser without losing existing columns/order. Cancel an unsaved chooser change. |
| I01 | Generate first index from Client Export into the existing output (choose Controlled Document if needed). Verify CALC reservation, index itself and all intended documents are included, with readable names, compact bordered rows and correct code/date. |
| I02 | Create Custom Report Template Library definition; copy standard; set DocumentIndex source/channel/filter/mappings; associate through output Documents > Add from Library. Confirm template remains a Library definition and correct output is selected. |
| I03 | Tweak a visible template/layout detail and Create PDF. Wait/Refresh for background completion and verify that exact tweak appears. Standard template and unrelated reports remain unchanged. Output record identity/history/links preserved. |
| L01 | Try release with no effective Owner on a test document. It blocks without advancing state. Set Library Owner and verify inherited Owner satisfies release. Then verify a local project Owner override is editable and clearing restores inheritance. |
| L02 | Change State shows occurrence and linked definition with full names/version cues. Select Released on both, inspect before Apply, then apply dependencies correctly. Per-row success/failure appears under Check; selection stays first column. |
| T01 | Create Client transmittal containing index only. Inspect Documents before saving, correct recipient/header values and save. No transmission or new share yet. |
| T02 | Attempt Transmitted with a deliberately unmet dependency or invalid document on a separate draft. Useful blocking message; state/evidence not partly committed. Correct through normal UI. |
| T03 | Transmit the valid draft **without opening Preview submission**. Automatic checks pass, dates/deadline and exact definition versions pin, source occurrence/membership traceability retained, covering PDF completes. |
| T04 | For FR, one numbered Awaiting Response review exists immediately at transmission. Awaiting Reviews finds it; name follows project scheme, Reference Name identifies issued document/version/revision. Retrying/refreshing must not duplicate it. FI/no-return code does not create an expected return on a separate case. |
| P01 | Manage > Share accepts exactly one responsible reviewer and CC/BCC. Review access/expiry/message before Create link. Named identities only; invalid multi-address Send to is rejected. Test email only if expressly authorised. |
| P02 | Manage access shows blue clickable URL and copy icon. Open as responsible reviewer. Transmittal page has covering PDF/email-style details; Documents contains issued drawings with viewer/review panel; no whole-transmittal feedback button. BCC is not disclosed. |
| P03 | Download one file and Download all zip. Verify files/bytes, names, covering PDF inclusion and no duplicate/wrong versions. Folder selection follows actual browser capability; do not claim a save prompt appeared if it did not. |
| R01 | Choose Approved with Comments and submit with neither comments nor PDF. Useful validation, no saved response/task. Then upload marked-up PDF with empty comments and submit once; standard either/or requirement succeeds. |
| R02 | Verify same expected review ID updated with decision/Description, reviewer/date and attached marked-up bytes, preserving prior Awaiting Response history. Viewer/download show the actual remarks, not the original PDF. Document locks after return. |
| R03 | Exactly one expected follow-up task is created by the configured transition. Check assignee priority (project Owner then Library Owner), nonempty description, clickable Related item, Project reference and Project Task reference (drawing's reference then Engineering fallback). No second portal submission to create a missing task. |
| R04 | Where authorised accounts exist, CC/BCC can view/download but cannot submit, reopen or overwrite reviews; unrelated user/expired/revoked link denied. Check API enforcement as well as hidden buttons. Record unavailable identity cases as Blocked. |
| R05 | Reopen for correction with reason; return a correction; preserve earlier evidence. Verify configured task behavior explicitly and reject accidental duplicates on retries. Do not allocate a new review number merely for a correction. |
| V01 | From follow-up task open Related item (same entity/follows latest), inspect General then Attached File. Move review through configured handling states; no requirement for removed Engineering resolution fields. |
| V02 | Set both released document rows to Work in Progress. Definition revision advances exactly once (A to B), occurrence resolves correctly, old released revision retained. Do not manually bump revision to hide a missing automation. |
| V03 | Correct code/forecast on membership. Previous actual date/deadline remain last-submission history; record current screen meaning. Regenerate through the linked template into same index record, verify PDF contents/revision and history, then release both rows. |
| V04 | Create a new transmittal and submit revision B. New issue has its own captured date/deadline and new expected review. Old transmittal/share still returns revision A bytes; original task still points to original review. No stale preview/library-category errors. |
| U01 | Install Purchasing configuration only, sample data off. Preserve outgoing scenario, administrator choices and all existing record histories. Verify shared RVD/evaluator configuration is installed without extra sample datasets. |
| U02 | Create small PO with two distinguishable lines using RVD requirements, including the same requirement definition on both lines. Before issue it is excluded; after issue Supplier Documents has distinct obligations and appropriate project/supplier/order names. Observe configured PO share-ready prerequisites. |
| U03 | Upload one requirement directly through Supplier Documents. Correct line updates and Awaiting acceptance reflects real evidence; another line's identical requirement stays outstanding. No upload to shared Library requirement template. |
| U04 | Accept, reject and replace test submissions. Views, overdue filter, shared columns and PO-line Documentation Status agree. Replacement requires acceptance; newer unrelated Library latest must not replace pinned evidence. |
| U05 | Share PO through supplier workflow, inspect Purchase Order/Applicable Documents/Required Vendor Documents tabs, upload another requirement as supplier and verify it appears in the same internal overview. No general workspace access. |
| U06 | Check date mapping in Settings (admin), explicit None behavior, undated not overdue, permission-limited records/evidence absent, repeated requirement obligations not collapsed. Accepted view must not imply physical receipt is complete. |
| A01 | Rerun configuration only after recording baseline administrator choices and immutable record evidence. Preserve renamed/custom categories, explicit None/date mapping, ribbon/layout choices, lifecycle/automation changes and histories; no duplicate sample or review records. |

## Bug handling

- Distinguish product, Manage seed, configuration, stale binary, environment,
  permission and documentation failures. Use the real UI path before assuming the
  record shown is the underlying definition or reviewed attachment.
- Preserve the failing record, relevant histories/links and reproducible evidence.
  Do not make a case pass with SQL state changes, manual revision bumps or deleting
  the old return/transmittal/share. Repair missing side effects without resubmitting
  already saved client evidence.
- Keep business choices in existing properties/lifecycles/automations/settings
  where they fit. Update shared Manage helpers and preservation tests for seed fixes.
- After code changes build current worktree, restart only owned apps, reload and
  verify. Run appropriate tests plus EN/NL localization checks for changed screens.
- Amend the public guide if actual agreed behavior differs. Separate future plans
  from implemented steps; do not document a deferred feature as available.

## User review after testing

Present the test report first: passed/failed/blocked, bugs fixed, unresolved risks,
served branch/worktrees and exact test workspace. Keep all test evidence.

Then replay the public sequence with a separate clearly named set of records so the
user can actually see the reservation, first transmission and return happen. Use a
second review workspace only if the user requests it; never reset/delete the first
test workspace. Proceed one action at a time and pause for the user's Next at each
review step, including before Apply, Create link and Submit review. Do not submit
another response to the same locked test return just to demonstrate a button.

The guided review is a separate completion stage; a successful automated run does
not mean the user has reviewed or approved the screens.
