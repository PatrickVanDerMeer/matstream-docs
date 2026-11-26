# Workspace setup

When a new workspace is created in MatStream, the platform automatically seeds a set of base configuration to give you a meaningful starting point. This page describes what is seeded and what you need to configure yourself.

---

## What is seeded automatically

When your workspace is created, MatStream seeds the following:

### Root folder

A root folder entity is created automatically. This is the top-level container in the Explorer folder tree. It cannot be deleted and is not visible as a regular entity — it is the structural anchor for the folder hierarchy.

### Base categories

A small set of base categories is created:

| Category | Family type | Notes |
|---|---|---|
| **Root** | Root | System category for the workspace root. Not selectable. |
| **Folder** | Folder | Used for folder browser entities. No lifecycle assigned. |
| **Task** | Occurrence | Carries the **Task** behaviour — due date, assignee, estimated hours. |
| **Occurrence** | Occurrence | Generic linked occurrence. |
| **File Occurrence** | Occurrence | An occurrence that carries a file. |
| **Document** | Definition | For file-based library entities. |
| **Item** | Definition | Generic item definition. |
| **Person** | Definition | For person records. |
| **Company** | Definition | Base party category; retained for your own company and unclassified parties after wizard setup. |

All of these except **Root** and **Folder** are assigned the default lifecycle (see below).

!!! note
    These are starting-point categories. Your administrator can add, rename, and configure additional categories to match your organisation's specific requirements.

### Default lifecycle

A lifecycle definition named **Default Lifecycle** is created with the following states and transitions:

**States:**

| State | Role |
|---|---|
| **Work in Progress** | Initial state — entity is being worked on |
| **For Review** | Submitted for review |
| **Approved** | Approved, ready for release |
| **Released** | Final released state |

**Transitions:**

| From | To | Purpose |
|---|---|---|
| Work in Progress | For Review | Submit for review |
| For Review | Approved | Approve |
| For Review | Work in Progress | Reject back for rework |
| Approved | Released | Release |
| Released | Work in Progress | Start a new revision cycle |

All base categories (except Folder) are assigned this lifecycle by default.

!!! note
    The default lifecycle is a starting point. Your administrator can create additional lifecycle definitions and assign them to specific categories to match your approval processes.

### Administrators group

An **Administrators** user group is created and the workspace owner is added to it. This happens as part of workspace creation, so a workspace always has an administrator whether or not anyone runs the Setup Wizard. It is a system group and cannot be deleted.

### Base properties

The following properties are created and available across all categories:

| Property | Type | Searchable |
|---|---|---|
| **Description** | Text | Yes |
| **Birth Date** | Date | No |
| **Comments** | Memo | Yes |

These properties are not automatically assigned to any category's display tabs — your administrator adds them to the relevant categories via the **Properties** tab in category configuration.

---

## What you need to configure

After workspace creation, your administrator should:

1. **Review and extend categories** — add domain-specific categories for your organisation (e.g. Purchased Part, Assembly, Work Instruction)
2. **Configure properties per category** — assign the relevant properties to each category's display tabs
3. **Configure lifecycle definitions** — create additional lifecycles if different categories need different approval processes
4. **Configure revision schemes** — set up revision schemes and assign them to categories that require formal revision tracking
5. **Configure numbering schemes** — set up automatic numbering for each category
6. **Set up user groups** — configure groups with appropriate permissions and add workspace users

Most of this can be done faster with the **Setup Wizard**, described below.

---

## Setup Wizard

The Setup Wizard, available from the workspace's **Setup** page in 
MatStream Manage, seeds ready-made configuration templates instead of
building categories, lifecycles, and properties by hand. It offers four
templates — **CRM**, **Engineering Project**, **Document Control** and **Integrations** — each with
options you can check independently.

### Using the wizard

1. Open the workspace in **MatStream Manage** and go to **Setup**.
2. In the **Choose** step, check what you want to apply. Checking a 
   template selects everything under it; you can also check its options 
   individually.
3. Click any item in the tree to see a short explanation of what it sets 
   up in the panel on the right.
4. Click **Next** to review your selection, then **Apply**.

While it runs, a progress bar shows how far along it is and the log 
below lists each item as it is created. Anything that already exists is 
skipped silently — it advances the progress bar but stays out of the 
log, so what you see listed is what was actually added. That also makes 
the wizard safe to re-run.

### Engineering Project

**Engineering Project → Engineering Project Configuration** is the main 
option, and it sets up considerably more than its name suggests — it 
builds a complete engineering and procurement workspace.

**The project itself**

- Twelve role groups: **Engineering Authors**, **Engineering Approvers**, **Project
  Management**, **Project Controls**, **Timesheet Approvers**, **Purchasing**, **Material Planning /
  Work Preparation**, **Warehouse**, **Quality Assurance & Inspection**, **Production Planning**,
  **Production**, and **Document Control**. Together with **Sales & CRM**, which is added by the
  independently selectable CRM template, these form the thirteen-role catalog. The applicable
  groups are wired into lifecycle transition and property permissions.
- Role-appropriate feature grants for Library, Explorer, entities, files, BOM, stock, tasks,
  printing, imports, and procurement. The wizard adds missing defaults when it is re-run but
  preserves grants an administrator assigned manually. External sharing is limited to selected
  collaboration roles, while AI remains administrator-only until it is deliberately granted.
- A **Project** folder category with the **Project** behaviour, its own 
  lifecycle (In Preparation → Work in Progress → On Hold → Closed / 
  Cancelled) whose every transition is granted to **Project Management**,
  and core properties (Title, Description, Client PO Number, SO Number,
  Shipping Address, Client).
- **Contacts**, **Documents**, **Tasks** and **Milestones** tabs, so 
  a Project immediately has somewhere to track people, files, work and 
  dated checkpoints.
- Separate **Supplier** and **Client** Library categories with contacts, addresses,
  documents and commercial details. A business with both roles uses two records.
  **Company** remains for your own company and unclassified parties. See
  [Suppliers, clients and addresses](../features/suppliers-clients.md).

**The engineering model**

- Definition categories **Part**, **Assembly**, **Weld Assembly**, 
  **Instrument**, **Equipment** and **WPS**, grouped in the category tree 
  under a parent called **Item**.
- A shared **Stock Number** numbering scheme, so an item's number *is* its 
  name.
- **BOM** tabs on Assembly and Weld Assembly, plus a **Welds** tab on Weld Assembly.
- **Part** display tabs in this order: General, Documents, Tasks, Suppliers,
  RVD, Stock, Sales, 3D. Part has no Uses or Services assignment. Re-running
  the engineering setup reconciles older Part assignments to this order and
  removes those two assignments; shared tab definitions remain available.
- A **Definition Lifecycle** (Work in Progress → For Review → Approved →
  Released → Obsolete) applied to all six definition categories, with 
  per-transition permissions for **Engineering Authors** and **Engineering Approvers** already
  configured. Authors submit and revise; Approvers review, release, and retire.
- A **BOM Folder** folder category, so the placed BOM sits in its own folder 
  inside the project and can carry its own Explorer column layout.

**Procurement**

- **Purchase Order**, with **Material Requirement Line** and **Purchase 
  Order Line** grouped underneath it.
- A **Procurement Lifecycle** (Engineering → Ready for Procurement → 
  Reserved / Ordered → Delivered → Assembled) attached to BOM Position, so 
  an engineer can flag an item as ready to buy.
- A **Purchase Order Lifecycle** (Open → Issued → Received → Closed).
- **Unit Price** on Purchase Order Line editable by Purchasing only, and
  **Is Stock Item** / **Minimum** / **Maximum Stock Qty** on every
  stockable item editable by Warehouse and Purchasing — the other groups
  read them. See [Users & groups](../admin/users-groups.md#property-permissions-seeded-by-the-wizard).

**Engineering Project Sample Data**, checked by default, additionally seeds a 
*Sample Engineering Project* containing a real piping BOM (a Lube Oil system 
with around 30 parts and a welded header), example milestones and tasks, and a 
client and a supplier company. It is the fastest way to see the whole model 
working before you configure anything of your own. Uncheck it if you want the 
configuration only — an empty workspace ready for your own data.

!!! tip "Expand the BOM to see it"
    In the sample project, the BOM folder contains one item — the Lube Oil 
    system. **Expand it** and its bill of materials is materialised into the 
    Explorer tree as individual parts, each one a real entity with its own 
    lifecycle that a buyer can act on.

### Time configuration

For the engineering setup's time-budget, hour-type, balance and rate records, see [Time configuration](../admin/time-configuration.md). Review the seeded choices and use the administrator controls there to adapt them; setup defaults are not a substitute for your organization's time policies.

### Document Control

**Document Control → Document Control Configuration** installs a complete,
revision-aware issue process:

- **Controlled Document**, **Transmittal**, **Submittal** and hidden
  **Document Issue Line** categories.
- Separate controlled-document, outgoing-transmittal and incoming-submittal
  lifecycles.
- Alphabetic document revisions and DOC / TR / SUB numbering schemes.
- A Documents tab on each package for adding controlled documents through
  Library Search.
- An issue automation which pins every package line to the exact document
  version visible when the transmittal is issued or the submittal is received.
- A4 landscape Word print templates for outgoing and incoming document
  registers.
- Live worklists for open packages, awaiting and overdue responses, and
  rejected document lines that require an update.

**Document Control Sample Project** adds its folders and records below
`Projects/<current year>/Sample Engineering Project`, creating that shared
project folder if it does not exist. The scenario uses project number
`P-2026-0042` and contains five
controlled documents, client / supplier / third-party companies, four outgoing
transmittals and two incoming submittals. One transmittal is issued while the
General Arrangement is revision A; the document is then advanced to revision B.
Opening or printing the original transmittal still resolves revision A. The
sample also includes received remarks, a rejected manual and overdue responses.

### Steps the wizard does not do

Two things still need a person after the wizard runs:

1. **Add users to Engineering Authors, Engineering Approvers and Project
   Management groups.** The groups are created empty, so until someone is
   a member, only administrators can move definitions through the Definition
   Lifecycle or a project through the Project Lifecycle. See
   [Users & groups](../admin/users-groups.md).
2. **Attach and configure the Create Material Requirement automation** on 
   the Procurement Lifecycle's *Engineering → Ready for Procurement* 
   transition, if you want requirements raised automatically. See 
   [Automations](../admin/automations-admin.md#feature-automations).

!!! tip
    Other domain templates — Quality Management,
    Inventory Management — are added over time. Check the wizard tree 
    for what's currently available in your version of MatStream.

### Re-running the wizard

Everything the wizard creates is matched **by name**, so re-running it is 
safe — existing items are skipped rather than duplicated, and the summary 
tells you how many of each were created versus skipped. Role grants are deliberately additive:
when a template role already exists, the wizard adds any missing template grants without removing
extra grants an administrator assigned manually.

The wizard adds missing configuration and applies targeted upgrades to recognizable former
defaults while preserving administrator choices. Standard business roles allow supported
categories to be found after their display names change. Review the completion warnings:
custom picker filters may need updating manually, and a former Company with both client and
supplier roles needs a deliberate split of its existing references.

The final **Separate suppliers and clients** step creates the two party categories and moves
single-role Company records without changing their IDs or links. It preserves own-company and
unclassified records. See [Upgrading existing parties](../features/suppliers-clients.md#upgrade-an-existing-workspace).

Sample records carry the Boolean custom property **Sample Data = Yes**, so users can filter
them in the Library and review them for deletion later. No badge or name prefix is added.
Existing customized records are not indiscriminately marked as samples. See
[Finding sample data](../features/library.md#finding-sample-data).

If the wizard reports *"did not fully apply"*, fix the reported problem and 
click **Run again** — it resumes from where it stopped.

---

## Related

- [Categories](../admin/categories.md) — configure category structure, properties, and schemes
- [Users & groups](../admin/users-groups.md) — set up user groups and permissions
- [Lifecycle definitions](../admin/lifecycle.md) — states, transitions and who may move between them
- [Automations](../admin/automations-admin.md) — attach and configure built-in automations
- [Revision schemes](../admin/revision-schemes.md) — configure revision label sequences
- [Numbering schemes](../admin/numbering.md) — configure automatic entity numbering
- [Inviting users](../admin/inviting-users.md) — add users to your workspace
- [Tasks](../features/tasks.md) — how Milestones work once a Project is set up


### Project configuration with Inventor and Timesheets

The **Inventor integration** also installs the **Project** folder category and the **BOM Position** occurrence category. A category-assignment rule places Library Items, Parts, Assemblies and Weld Assemblies added directly to a Project into BOM Position. The linked Library definition keeps its own category and lifecycle.

BOM Positions start in **Engineering Lifecycle → Work in Progress**. The seeded engineering workflow includes **Engineering Ready**, **Release to Procurement** and **Release to Production**. A separate **Procurement Lifecycle** is assigned for handover. Release transitions prepare the project position and pin the engineering version and links it uses. Installing configuration does not release any items or create procurement orders.

Administrators can edit the categories, category-assignment rule, lifecycle states, handover switches and transition materialization setting in Configuration. Rerunning the integration preserves installed configuration, including administrator changes. Existing Base occurrences are not silently recategorized; change their category explicitly and assign the new category's initial lifecycle state.

**Timesheets and Leave** also installs the shared **Project** category for project bookings. It reuses an existing Project category and does not require Inventor integration or the full Engineering Project template. Both features share the same Project category when selected together.
