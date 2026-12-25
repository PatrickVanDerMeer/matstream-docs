# Categories

Categories are the building blocks of your MatStream configuration.
A category defines the structure of an entity type — what properties
it carries, which lifecycle applies, which revision scheme is used,
and how it is numbered. Every entity in MatStream belongs to exactly
one category.

Think of categories as templates. When a user creates a new entity,
they select a category — and everything about that entity's structure
is determined by that category's configuration.

---

## What a category defines

| Setting | What it controls |
|---|---|
| **Name** | The display name of the category (e.g. Purchased Part, Work Instruction) |
| **Description** | An optional description of the category's purpose |
| **Properties** | The data fields available on entities of this type |
| **Lifecycle definition** | The states and transitions entities move through |
| **Revision scheme** | The sequence used for formal revision labels (A, B, C or 1, 2, 3) |
| **Numbering scheme** | The template used to generate unique entity numbers |
| **Display tabs** | Which tabs appear on the entity detail page (General, Uses, Where-Used) |
| **Tab settings** | Column configuration, category filters, and link behaviour per tab |

---

## Category behaviors

Beyond the family type (Folder, Occurrence, Definition), a category can 
optionally be given a **behavior** — an extra capability layered on top 
of the plain entity model. A category without a behavior is a normal 
entity type; a category with a behavior gets extra data and extra 
built-in logic.

| Behavior | What it adds |
|---|---|
| **Project** | Marks a folder category as a project root. Anything created underneath it — parts, tasks, milestones, sub-folders — can be traced back up to the project it belongs to. |
| **Task** | Gives the category a plan (due date, assigned user, estimated hours) and its own status. Used for both work Tasks and Milestones — a Milestone is simply a Task-behavior category with a zero-duration lifecycle. |
| **Stock Line** | Marks the category as *being* a stock movement. Ordered, received, reserved and shipped quantities are computed live from the stock ledger. Use it for purchase-order and sales-order lines. |
| **Material Requirement** | Marks the category as a statement of *demand* rather than a movement. Required quantity and required-by date are stored on the line itself; nothing is posted to stock until a buyer reserves or orders against it. |
| **Stock Location** | Marks the category as a physical or logical stock location, showing on-hand, reserved, available, and on-order quantities. |
| **Filter Item** | Gives entities of this category a saved, re-runnable search instead of fixed content — used for smart, query-driven folders. |
| **Purchase Order** | Identifies a purchase-order header for procurement actions. |
| **Required Vendor Document** | A vendor-document requirement fulfilled by an occurrence-owned document; shared Library requirements are templates. |
| **Hour Rate** | Effective-dated cost and sales rates. See [Time tracking](../features/time-tracking.md#hour-rates). |
| **Service** | A procurable service used by planning. |
| **Resource** | A person, team, machine or supplier used for capacity planning. |
| **Photo** | An image occurrence managed through a [Photo Gallery](../features/photo-gallery.md). |
| **Supply Source** | An item-owned supplier reference with purchasing terms. |
| **Hour Type** | Effective-dated time classification, factors and target-counting rules. |
| **Time Balance** | A leave or banked-hours balance bucket. See [Leave and time balances](../features/time-balances.md). |


Most categories don't need a behavior at all. Assign one only when the 
category needs the specific extra data or logic listed above — for 
example, assign **Project** to your top-level project folder category, 
and **Task** to both your Task and Milestone categories.

!!! note "Stock Line vs Material Requirement"
    The distinction matters. **Stock Line** means *"this row's numbers come from the ledger"* — true of a purchase-order line, whose ordered and received quantities are sums of stock movements. A **Material Requirement** is a statement of need: someone has said they want four of something by a date. Nothing has moved in stock, so its quantity lives on the line as a normal property and it posts no ledger entry. Using Stock Line for requirements makes stock appear to be on order when no order exists.

!!! note "Live filters and released snapshots"
    Filter Items support saved searches and released membership snapshots. See [Filter Items & Snapshots](../features/filter-items.md) for scopes, settings and release behavior.

---

## Grouping categories

Categories can be nested under a **parent category** purely to organise the 
list. In the Categories tree you might see *Part*, *Assembly*, *Weld Assembly*, 
*Instrument* and *Equipment* gathered under a parent called **Item**, or 
*Material Requirement Line* and *Purchase Order Line* under **Purchase Order**.

This grouping is presentation only:

- Children do **not** inherit properties, tabs or lifecycles from the parent. Every category stands alone.
- Filtering or searching for the parent does **not** return entities of its children.
- A parent may hold its own entities like any other category — being a parent does not make it abstract.

!!! warning "A parent must be the same family type as its children"
    A Definition category can only be nested under another Definition category, an Occurrence under an Occurrence, and so on. If you set a parent of a different family, the setting is saved but silently ignored — the category simply appears at the top of its own family instead. If a category refuses to nest where you put it, this is almost always why.

You can also drag categories onto one another in the Categories tree to re-parent them.

### Hiding a category from the New dialog

A category used purely as a heading, or one whose entities are only ever 
created by the system, should have **Show in New dialog** unticked in the 
category editor. That removes it from the New dialog, the Change Category 
dialog, document upload and data import — while leaving it fully editable in 
Configuration.

Material Requirement Line and Purchase Order Line are both hidden this way: 
their entities must be created through the procurement process so that the 
matching stock ledger entries are written. One created by hand would show zero 
quantities.

---

## Planning your categories

### Library visibility and occurrence scope

In the category editor's **General** tab, set **Visible in Library search** to include or omit a category from both the Library category filter and its search results. This is separate from **Show in New dialog** and does not change permissions. Definition categories are visible by default; occurrence categories require enabling.

For occurrence categories, choose **Occurrence scope in Library search**:

| Scope | Records included |
|---|---|
| **All occurrences** | Occurrences of the category regardless of ownership, including unplaced records. |
| **Library-owned occurrences** | Occurrences owned beneath a Library definition rather than an Explorer structure. |
| **Explorer-owned occurrences** | Occurrences owned beneath an Explorer folder or root structure. |

Scope follows current ownership links, not the category of a linked definition. The same occurrence category can therefore be used in a Library BOM and an Explorer project while only its Explorer placements appear in search.

Setup enables **Company Address** with All occurrences. **BOM Position** is hidden from Library search by default because project placements can be found through Explorer search. Administrators can enable it again; its seeded occurrence scope is Explorer-owned. Setup reruns preserve configured visibility and scope. Library results include **Parent**, **Project** and **Path** where that context is readable.

Supplier and Client are independently configurable Definition categories. See [Suppliers, clients and addresses](../features/suppliers-clients.md) for setup, naming and upgrading former Company records.

Before configuring categories in MatStream, it is worth spending time
planning your category structure. A well-designed category structure
makes the platform intuitive for users and reduces the need for
reconfiguration later.

### Start with your entity types

Begin by listing the types of items your organisation needs to manage.
For each type, ask:

- What information do we need to record? (→ properties)
- What approval process does it follow? (→ lifecycle definition)
- How do we number it? (→ numbering scheme)
- How do we label formal revisions? (→ revision scheme)
- Does it link to other entity types? (→ display tabs and links)
- Is it a Folder, a Definition or an Occurrence? (→ [Choosing a family](#choosing-a-family))

### Choosing a family

Every category belongs to one of three families. The family decides what its
entities are *for*, so settle it before anything else. You choose it in the
**Family** drop-down of the **New Category** dialog; the category editor does
not show a Family field afterwards.

There are exactly three category families: **Folder**, **Definition** and
**Occurrence**. A **filter folder** is not a fourth family: it is a Folder
category with the **Filter** behavior (Filter Item), just as a project is a
Folder category with the **Project** behavior. The family says what kind of
entity it is; the [behavior](#category-behaviors) adds an extra capability.

<a class="concept-video" href="../media/MatStream-Category-Families.mp4" target="_blank" rel="noopener noreferrer" aria-label="Watch Category families explained (opens in a new tab)">
  <span class="concept-video__thumbnail">
    <img src="../images/MatStream-Category-Families-poster.jpg" alt="Category families: Folder, Definition and Occurrence, and which one to choose" width="320" height="180" loading="lazy">
    <span class="concept-video__play" aria-hidden="true">▶</span>
  </span>
  <span class="concept-video__caption">Watch category families explained</span>
</a>

| Family | Its job | Typical categories | Where its entities live |
|---|---|---|---|
| **Folder** | **Organises.** Holds other entities and gives them structure. | Project, Warehouse, Filter | The Explorer folder tree |
| **Definition** | **Describes.** One reusable master record of something. | Part, Assembly, Supplier, Client | The Library |
| **Occurrence** | **Uses.** A use or record of something in a context: a placement, a part of something else, or an order. | BOM Position, Company Address, Photo, Required Vendor Document, Sales Order, Purchase Order | The Explorer under a project or folder, or beneath a Library definition |

Ask these questions in order and stop at the first yes:

1. **Is its main job to organise other things?** A container, such as a project
   or a warehouse, or a saved search: it is a **Folder**. Holding items is not
   enough on its own. An assembly also contains parts, but it is a thing in its
   own right, so it is a Definition.
2. **Is it a thing you describe once, in the Library?** A part, an assembly, a
   supplier or a drawing: it is a **Definition**. This also holds when only one
   project uses it: a Definition can be
   [made project-specific](../features/library.md#project-specific-items) and
   stays a Definition.
3. **Is it a use of something, a part of something else, or an order?** A valve
   placed in a project, a company address, a photo, a Sales Order or a Purchase
   Order: it is an **Occurrence**. An occurrence often links to a Definition and
   carries its own quantity, state or values.

If you are still unsure, use these tie-breakers:

- **One record, or one per use?** If the same thing appears in two places and
  both should share a single record, it is a Definition. If each place needs its
  own quantity, lifecycle state or overrides, each place is an Occurrence of a
  Definition.
- **Can it exist without the thing it belongs to?** A BOM position, an address
  or an uploaded certificate exists only as part of something else, so it is an
  Occurrence. A drawing made for one project has its own record, even when the
  project owns it, so it is a Definition.
- **Do you keep stock of it, or import quantities against it?** Stock and
  quantity imports are held against Library items, so only Definition categories
  qualify.
- **Must it be found in the Library?** Definition categories are visible in
  Library search by default. Occurrence categories must be enabled; see
  [Library visibility and occurrence scope](#library-visibility-and-occurrence-scope).

#### Worked examples

| Thing | Family | Why |
|---|---|---|
| A ball valve | Definition | The catalogue item: described once, used by many. |
| That valve placed in a project as a BOM Position | Occurrence | Its own quantity, unit and lifecycle state; linked to the valve, inheriting from it. |
| A drawing made for one project | Definition | Still a Library item with one master record; it can be made project-specific. |
| A supplier | Definition | One master record per business. |
| The supplier's address | Occurrence | Owned by the company record; setup enables it for Library search. |
| A project | Folder | A container; give it the **Project** behavior. |
| The requirement "Material Certificates (EN 10204 3.1)" | Definition | A reusable Library requirement, assigned to items. |
| The certificate a supplier uploads for a purchase-order line | Occurrence | A Required Vendor Document row owned by that line; it holds the supplier's file. |
| A Material Requirement Line | Occurrence | A statement of need inside a project, with its own quantity and date. |
| A Sales Order or Purchase Order | Occurrence | An order in your work; its business role requires this family. |

#### What the family already fixes

Some settings only work with a particular family, and MatStream refuses the
others:

- **Business roles.** Warehouse and Purchasing require the Folder family.
  Part, Assembly, Equipment, Weld Assembly, Company, Supplier and Client require
  Definition. Sales Order, Sales Order Line, Quotation, Quotation Line, Purchase
  Order, Purchase Order Line and Material Requirement Line require Occurrence.
  Saving a category with the wrong family fails with "The *role* role requires
  the *family* family."
- **Behaviors.** **Filter Item** is only offered on Folder categories. **Photo**
  is only valid on Occurrence categories, and it must allow file attachment.
- **Parents.** A parent category must be in the same family as its children; see
  [Grouping categories](#grouping-categories).
- **Files.** Whether entities can hold a file is a separate setting, **Is a
  file** in the [category editor](category-editor-dialog.md). It is available
  to Definition and Occurrence categories only; a Folder never holds a file.
  Choosing the family does not turn it on.

!!! tip "Decide before you create entities"
    Because the editor does not let you change the family, choose it when you
    create the category, before any entities exist. The decisions above, and the
    warning about changing the behavior of a category in use, are much cheaper
    to get right first than to repair later.

### Example category structures

**Engineering / PLM:**

| Category | Lifecycle | Revision scheme | Numbering |
|---|---|---|---|
| Raw Material | Engineering workflow | Alphabetic (A, B, C) | RM{yyyy}{0000} |
| Purchased Part | Engineering workflow | Alphabetic (A, B, C) | PP{yyyy}{0000} |
| Manufactured Part | Engineering workflow | Alphabetic (A, B, C) | MP{yyyy}{0000} |
| Assembly | Engineering workflow | Alphabetic (A, B, C) | AS{yyyy}{0000} |
| Drawing | Drawing workflow | Numeric (1, 2, 3) | DWG{yyyy}{0000} |

**Quality management:**

| Category | Lifecycle | Revision scheme | Numbering |
|---|---|---|---|
| Non-conformance | NCR workflow | Numeric (1, 2, 3) | NCR{yyyy}{0000} |
| Corrective action | CAPA workflow | Numeric (1, 2, 3) | CAPA{yyyy}{0000} |
| Audit finding | Audit workflow | Numeric (1, 2, 3) | AF{yyyy}{0000} |
| Customer complaint | Complaint workflow | Numeric (1, 2, 3) | CC{yyyy}{0000} |

**Document control:**

| Category | Lifecycle | Revision scheme | Numbering |
|---|---|---|---|
| Work instruction | Document workflow | Numeric (1, 2, 3) | WI{yyyy}{000} |
| Quality manual | Document workflow | Numeric (1, 2, 3) | QM{000} |
| Engineering spec | Document workflow | Numeric (1, 2, 3) | ES{yyyy}{000} |
| Test procedure | Document workflow | Numeric (1, 2, 3) | TP{000} |

**Project management** (seeded by the Setup Wizard's Engineering Project configuration):

| Category | Lifecycle | Numbering | Behavior |
|---|---|---|---|
| Project | Project (In Preparation → Work in Progress → On Hold → Closed / Cancelled) | PR{yyyy}{000000} | Project |
| Milestone | Milestone (Planned → At Risk → Reached / Missed) | — | Task |
| Task | — | — | Task |

!!! tip
    Numbering templates use `{yyyy}` for the year and `{0000}`-style 
    zero tokens for the auto-incrementing sequence — see 
    [Numbering schemes](numbering.md) for the full token reference.

---

## Configuring a category

Categories are configured in the **Configuration** area of MatStream.
To create or edit a category:

1. Navigate to **Configuration → Categories**
2. Click **New** to create a new category, or select an existing category and click **Edit**
3. The category editor dialog opens — fill in the general settings (name, lifecycle, revision scheme, numbering scheme)
4. Navigate to the **Properties** tab to configure which properties this category uses
5. Navigate to the **Display Tabs** tab to configure which tabs appear on the entity detail page
6. Click **Save** to save your changes without closing, or **Save and Close** to save and close the dialog
7. Click **Cancel** to discard all unsaved changes and close the dialog

!!! warning "All changes are held in memory until you save"
    The category editor holds all changes — property assignments, sort
    order, group names, permissions, display tab assignments — in memory
    until you click **Save** or **Save and Close**. Clicking **Cancel**
    or closing the dialog without saving discards all changes. Nothing
    is written to the database until you explicitly save.

!!! warning "Changing categories on existing entities"
    Changing a category's property set after entities have been created
    can affect existing data. Adding new properties is safe — existing
    entities will show the new property as empty. Removing properties
    is not recommended if entities already have values for that property.
    Plan your category structure carefully before creating entities.

---

## Configuring properties

Properties are configured on the **Properties** tab within the category editor.

### Adding a property

1. Open the category editor and navigate to the **Properties** tab
2. Click the **+** button in the toolbar
3. The property picker dialog opens — select one or more properties to add
4. The selected properties appear in the grid immediately (not yet saved)
5. Click **Save** or **Save and Close** to persist the assignment

### Configuring a property assignment

Once a property is assigned, you can configure it directly in the grid:

| Field | What it controls |
|---|---|
| **Group** | An optional heading to group related properties on the entity form |
| **Required** | Whether the property must be filled before an entity can be saved |
| **Default value** | An optional pre-filled value for new entities |

Drag rows to reorder properties. The sort order determines the sequence
in which properties appear on the entity detail page.

### Removing a property

Select the property row and click the **×** button. The removal is
held in memory until you save — click **Cancel** to undo the removal
before saving.

### Property permissions

Select a property in the left grid to configure which workspace groups
can view and edit it. Permissions are loaded lazily when you first
select a property, and are saved when you click **Save** or **Save and Close**.

---

## Configuring display tabs

Display tabs control what appears on the entity detail page for entities
of this category. Each category can have one or more tabs. Available
tab types include:

| Tab type | What it shows |
|---|---|
| **General** | The property fields for this entity |
| **Uses** | Entities that this entity links to (BOM children) |
| **Where-Used** | Entities that link to this entity (BOM parents) |

### Adding a display tab

1. Open the category editor and navigate to the **Display Tabs** tab
2. Click the **+** button in the toolbar
3. The display tab picker dialog opens — select one or more tabs to add
4. The selected tabs appear in the grid immediately (not yet saved)
5. Click **Save** or **Save and Close** to persist the assignment

### Reordering display tabs

Drag rows in the display tab grid to change the order in which tabs
appear on the entity detail page. The new order is held in memory
until you save.

### Removing a display tab

Select the tab row and click the **×** button. The removal is held
in memory until you save.

### Tab permissions

Select a display tab in the left grid to configure which workspace
groups can view and edit it. Permissions are loaded lazily when you
first select a tab, and are saved when you click **Save** or **Save and Close**.

!!! tip "Filter by category"
    For Uses and Where-Used tabs you can configure a category filter
    to reduce noise for users. For example, an Assembly's Uses tab
    might be filtered to show only Parts and Sub-assemblies — hiding
    documents and quality records that are linked but not relevant
    in a BOM context.

---

## Category permissions

Access to individual display tabs and properties can be restricted
per user group. This allows you to show different views of the same
entity to different roles — for example:

- Engineers see all properties and tabs
- Procurement sees only commercial properties (supplier, lead time, price)
- Quality sees only quality-relevant properties and the NCR tab
- Read-only users see released entities with a restricted property set

Tab and property permissions are configured within the category editor.
Select a property or tab in the left grid to open its permissions panel
on the right.

---

## Save, Cancel, and unsaved changes

The category editor uses a deferred save model — no changes are written
to the database until you explicitly click **Save** or **Save and Close**.

| Button | Behaviour |
|---|---|
| **Save** | Saves all changes and keeps the dialog open |
| **Save and Close** | Saves all changes and closes the dialog |
| **Cancel** | Discards all unsaved changes and closes the dialog |

The **Save** and **Save and Close** buttons are disabled when there are
no unsaved changes. The footer shows "Unsaved changes" when changes are
pending.

---

## Best practices

**Keep categories focused** — each category should represent a distinct
entity type with a consistent set of properties. Avoid creating a
single catch-all category with dozens of optional properties.

**Reuse lifecycle definitions** — if multiple categories follow the
same approval process, assign them the same lifecycle definition
rather than creating separate ones. This makes lifecycle changes
easier to manage.

**Use consistent numbering prefixes** — give each category a distinct
prefix in its numbering scheme (PP- for purchased parts, AS- for
assemblies, WI- for work instructions). This makes entity numbers
self-describing.

**Plan property names carefully** — property names are shown to users
and used in search filters. Use clear, consistent names that match
your organisation's terminology.

**Start simple** — begin with the minimum category structure needed
for your initial use case and expand as your needs become clearer.
It is easier to add properties and categories than to restructure
an established catalogue.

---

## Project article insertion rule

Engineering Project Configuration seeds **Project articles → BOM Position** under **Configuration → Categories → Assignment Rules**. It matches Assembly, Weld Assembly, Item or Part definitions inserted directly under a Project. The resulting occurrence uses the target category's default lifecycle and initial state.

Select the rule to edit **Parent category** and the **Source category is any of** checkboxes. The rule's target category, name, enabled state and priority are editable in the grid. Category matches are exact and stored by ID, so renaming a category preserves the match. Selecting Item does not implicitly select its child categories. The rule does not set quantity units.

To create another such rule, choose **New**, select the target category, then **Use Library insertion categories**. Ordinary assignment rules continue to use the property/file criteria editor. Setup preserves later changes or deletion of this seeded rule.

For existing Base occurrences, use **Actions → Change Category**, then assign the intended lifecycle and initial state through **Change State**. Changing a rule alone does not reclassify existing occurrences. See the [tested assembly workflow](../workflows/engineering-add-assembly.md).

---

## Next steps

- [Users & groups](users-groups.md) — configure who can access and
  approve entities in each category
- [Numbering schemes](numbering.md) — configure the numbering templates
  used by your categories
- [Lifecycle](../entities/lifecycle.md) — understand how lifecycle
  definitions work
- [Properties](../entities/properties.md) — understand how properties
  work from a user perspective
- [Project Management](../solutions/project-management.md) — a worked
  example of the Project behavior in action

## Business roles

**Company**, **Supplier** and **Client** roles identify the standard party categories independently
of their display names. Keep the appropriate role when renaming one of these categories so
setup can find it again. Their properties, tabs, defaults, visibility and picker filters remain
administrator configuration. See [Suppliers, clients and addresses](../features/suppliers-clients.md).

In the category editor, **Category purpose** selects a business role and behavior together using built-in starting points. Presets can also supply optional defaults for version creation policy, file attachment and Suppress children when selected; each can instead keep the current setting. The role and behavior are selected together through Category purpose. The role identifies the sales, purchasing, article or warehouse process served by a category independently of its display name. Keep that role when renaming a standard category. For example, a category named Customer Order can retain the Sales Order role. Sales Order and Sales Order Line roles each have one category per workspace; clear an old assignment before assigning a replacement. Administrators can override the resulting settings in each category; there is no separate preset settings page. Opening a category never applies preset defaults.

A role identifies a process; grants, category access and lifecycle permissions still determine who can perform its actions. For custom lifecycle captions, configure the corresponding state business roles in the lifecycle editor. Explicitly configured filters using name text remain administrator configuration and may need their criteria updated when captions change.
