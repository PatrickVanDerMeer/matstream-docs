# Procurement

Procurement in MatStream runs on the same entities as engineering. A material requirement, a purchase order and its lines are all governed entities with their own categories, lifecycles, properties and permissions — so demand, ordering and receipt form one traceable chain instead of three spreadsheets.

This page covers the buyer's workflow. For the stock quantities behind it, see [Stock management](stock.md).

The standard Vendor picker and item Suppliers tab use the **Supplier** Library category.
Use a separate **Client** record when the same business is also a customer. See
[Suppliers, clients and addresses](suppliers-clients.md) for setup and migration of older Company records.

### Supplier price dates

**Price Updated On** is editable on an item's Suppliers tab. The seeded
**Supplier: Set Price Updated On** script dates a changed Unit Price on save, unless
Price Updated On was also submitted in that save. A manually entered date, including a cleared
date, takes precedence regardless of the order in which you edit the fields.

Administrators can edit or disable this script in **Configuration → Automations** and review
its assignment on **Supply Source → Properties → Unit Price → Automations**. Setup reruns
preserve an existing script. The date behavior is configured through this automation rather
than a hidden database price-update trigger.

---

## The chain

```
Engineering item  →  Material Requirement  →  Purchase Order line  →  Receipt  →  Stock
   (Explorer)          (demand, no stock)      (on order)            (on hand)
```

Each step is linked to the one before it, so any purchase order line can be traced back to the requirement that justified it, and from there to the item and project that caused the demand.

| Link | What it bonds |
|---|---|
| Requirement source | The requirement line → the project occurrence that generated it |
| Fulfilment link | The purchase-order line → the requirement line it fulfils |

---

## Required vendor documents: category limitation

Keep exactly **one enabled occurrence category with Required Vendor Document behavior** in the workspace. The standard setup provides this category. Checklist generation requires it when creating RVD rows; multiple enabled RVD occurrence categories cause generation to fail when a new row is needed. Category filters on a display tab do not select the category used by automatic checklist generation.

Use that same occurrence category for different requirements, such as Technical Datasheet, Material Certificate and Operating Manual. These requirements are separate reusable Library definitions, not separate occurrence categories. Administrators can maintain their names, descriptions and item assignments through the Library and each item's **RVD** tab, subject to configured permissions and tab actions.

Library requirements describe what is needed; they do not receive supplier files. Purchase-order lines own the generated RVD checklist rows to which suppliers submit their files. Multiple RVD occurrence-category routing is not currently supported.

## Raising a requirement

A **Material Requirement** records that something is needed: this quantity, by this date, for this project. Raising one moves nothing in stock and writes no ledger entry.

Requirements are normally raised automatically. Attach the **Create Material Requirement** automation to a lifecycle transition — typically the one that moves an item to *Ready for Procurement* — and releasing an item raises a requirement against its owning project, linked back to the item that caused it.

The owning project is found by walking up the folder tree from the item, so one automation configuration serves every project in the workspace.

### Release project BOM items for purchasing or production

Engineering Project configuration installs **BOM: Route Released Item** in **Configuration → Automations**.
Finalize the linked Library definition, move the project **BOM position** to **Engineering Ready**,
then choose **Change State → Release for Fulfilment**. Release individual BOM positions that need
fulfilment; releasing an assembly does not automatically release all its children.

The default automation uses the first row in the Library item's **Suppliers** tab, in supplier priority order:

| Selected supplier | Default output |
| --- | --- |
| Company with **Is Own Company** checked | A **Production Order** in the owning project |
| Third-party supplier | An **MR** for the uncovered requirement, linked to the project and BOM position |

New source pickers include **Company** and **Supplier** so the own legal entity can be selected.
An existing customized or supplier-only picker is preserved; an administrator can include **Company**
in the Suppliers display tab's Library category filter when internal sources are needed.

A missing or unlinked supplier produces an automation error instead of guessing a route. Inspect the
transition result and automation run history before continuing. Existing **Release to Procurement**
remains an explicit purchasing handoff. **Release to Production** uses the separately editable
**BOM: Create Production Order** automation.

Production orders start in **Draft**. Their quantity and unit come from the source BOM position;
**Production Item** and **Source BOM Position** provide navigation back to the item and project demand.
The generated output retains the triggering source version, and the source item's definition is pinned
to the released revision. Repeated releases reuse the existing production order for that source and
output category. Review the existing output before changing a position from purchasing to production
or the reverse. Changes to BOM quantities do not silently revise an existing production order.

The default production lifecycle is **Draft → Released → In Progress → Completed**, with cancellation
paths. In the seeded permissions, Administrators, Production Planning and the Production group (operators) can release, start and complete an order, but only Administrators and Production Planning can **cancel** one, because cancelling scraps a whole production run. Completing an order records workflow progress; material consumption, finished-goods stock posting
and machine scheduling require your own configured process.

#### Configure your company's process

Open **Configuration → Automations → BOM: Route Released Item**. Both its JavaScript and its
**Parameters (JSON)** are editable in the application:

| Parameter | Purpose |
| --- | --- |
| `RouteMode` | `Supplier` selects by the first supplier; `Production` or `Purchase` makes the route explicit. |
| `OwnCompanyRoute`, `ThirdPartyRoute` | Choose `Production` or `Purchase` for each supplier class. |
| `OwnCompanyPropertyId` | Supplier boolean property that identifies an own-company source; property labels may be renamed. |
| `SupplySourceCategoryId` | The Supply Source category read by the script runtime. |
| `MRCategoryId`, `ProductionCategoryId` | Target categories for the two outputs. |
| `ProductionFolderId` | A fixed Explorer folder; empty uses the owning project. |
| `ProductionNamePrefix` | Prefix for generated order names. |
| `ItemPropertyId`, `SourcePropertyId` | Output reference properties, configured on the production-order category. |

The first-supplier rule is part of the editable script. Change it or replace the automation to suit
another process. An own-company source can also follow the purchasing route when that is the
configured policy, for example for intercompany procurement.

Use **Configuration → Lifecycle Definitions → Engineering Lifecycle → Transitions → Automations** to change where
the automation runs or override its parameters on a specific transition. Configure production-order
categories, fields, lifecycle states and permissions through their regular configuration screens.
The Automation editor's API Reference describes `getSupplySources()`, `getSource()`,
`createMaterialRequirement()` and `createLinkedEntity()`; creation actions must be the only write
in a script run. The editor's **Run** button uses sample data and previews actions.

Setup installs this workflow once. Later setup runs preserve scripts, parameters, names, enabled flags,
removed assignments, lifecycle changes and category customizations. Installation metadata does not
control runtime routing; the configured automation does.

!!! warning "Do not create requirement lines by hand"
    Requirement and order-line categories are hidden from the New dialog deliberately. A line created by hand has no matching links or ledger entries, so its quantities read zero and the stock picture is wrong.

---

## Reading a requirement line

Every requirement tracks three quantities against what was asked for:

| Quantity | Meaning |
|---|---|
| **Required Qty** | What is needed |
| **Reserved Qty** | Covered from existing stock |
| **Ordered Qty** | Covered by a purchase order |
| **Open Qty** | Required − Reserved − Ordered — what still needs sourcing |

**Open Qty is the buyer's working number.** A requirement is finished when it reaches zero, no matter how it got there: four needed can be two reserved from the shelf and two bought, and the line is then complete.

---

## Covering a requirement from stock

1. Open the requirement line, or select it in the buyer's working list.
2. Choose **Reserve from stock**.
3. Pick the location to reserve from and the quantity.
4. Apply.

The reservation writes an `MR Reservation` movement to the ledger and raises Reserved Qty. Reserved stock stays on hand but is no longer *available* — see [Stock management](stock.md) for how the two differ.

Existing reservations for an item can be reviewed and released again from the item's Stock tab.

---

## Raising purchase orders

Select one or more requirement lines and choose **Create purchase order**. The dialog shows what you selected and how it will be grouped.

**One purchase order is created per vendor.** Selecting twenty requirements across six vendors produces six orders, each covering its own lines.

| Option | Effect |
|---|---|
| **Merge identical items into one order line** | The same item appearing on several requirements becomes one order line. Quantities are summed and the earliest required date is kept. Each requirement is still tracked separately, so coverage stays per requirement. |

When the dialog finishes it reports three things:

- **Created** — each order number, with its line count and how many requirements it covers.
- **Skipped** — requirements that could not be ordered, each with its reason. A skipped line never blocks the rest of the order.
- **Warnings** — anything worth knowing that did not stop the order.

Requirements that were covered move to **Ordered**, and their Ordered Qty rises.

### The supplier block of an order

An order carries the supplier's **Address**, **Email** and **Phone**, which print on the document.
You do not type them; they follow two fields while the order is open:

1. Choose the **Vendor**. The company's address, email and phone appear in the supplier fields, and
   any **Supplier Contact** from a previous vendor is cleared.
2. Optionally choose a **Supplier Contact**. The list offers only the contacts placed on that vendor
   (its **Contacts** tab), so a Sales department can carry its own mailbox. The contact's address,
   email and phone replace the company's; a field the contact leaves empty keeps the company's value.

The values are filled in before you save, so you can correct them by hand, and **Cancel** throws them
away. A contact's own email and phone fall back to the person it points at, and its address falls
back to the company it sits under; type a value on the contact to override either.

### How the vendor is chosen

Two vendor properties are in play, and they mean different things:

| Property | Where it lives | Meaning |
|---|---|---|
| **Preferred Vendor** | The requirement, inherited from the item definition | The demand side's preference — who we would like to buy this from |
| **Vendor** | The purchase order | Who was actually ordered from |

MatStream resolves the vendor by walking the chain: the requirement line's own value first, then the occurrence that sourced it, then the library definition. A requirement with no vendor anywhere in that chain is reported in **Skipped** and left for you to deal with — it never blocks the other lines.

---

## Receiving

1. Open the purchase order and choose **Receive purchase order lines**.
2. Set **Receive into** — the stock location the goods are arriving at.
3. Enter the received quantity per line.
4. Receive.

Receipt posts a `PO Receipt` movement, moving quantity from On Order to On Hand at the receiving location, and settles the ordered quantity on the originating requirement. Partial receipts are supported: receive what arrived and the rest stays outstanding.

---

## Cancelling an order

A whole order or named lines of it can be cancelled.

- A cancelled order is **kept, never deleted** — it may already have been sent to the vendor.
- The order moves to **Cancelled**.
- Requirements that the cancelled lines were covering return to **Requested**, with their Ordered Qty released, so they reappear as open demand.
- Lines that have already received goods, or that have nothing outstanding, are reported as skipped rather than failing the whole call.

---

## On Order quantities

The On Order figure is maintained by two lifecycle automations rather than by the order screens directly:

| Automation | When it runs |
|---|---|
| **PO: Add to On Order** | A purchase-order line enters *Ordered* — adds the ordered quantity to On Order |
| **PO: Release from On Order** | A line leaves *Ordered* — releases the On Order quantity again |

If On Order never moves in your workspace, check that both automations are attached to the purchase-order lifecycle transitions and that their settings are complete — an automation with missing required settings is marked with a warning triangle in the transition's Automations tab.

---

## Required vendor documents

Buying an item often means chasing paperwork as well as goods. A library item can declare the documents its vendor must supply — general arrangement drawings, technical datasheets, IOM manuals, material certificates, inspection and test plans, FAT reports, pressure test certificates, declarations of conformity, recommended spare parts lists.

- On the library item, these are **requirement templates**: they define what is needed, not the files themselves.
- When the item is placed in a project — and again when procurement freezes the item revision — the project occurrence receives **its own document rows** from those templates.
- Each row has its own lifecycle: *Required → Submitted → Accepted*, so the state of vendor documentation is visible per project.

!!! warning "Vendor files belong to the occurrence, never the library item"
    The library row is a template shared by every project that uses the item. Uploading a vendor's certificate onto it would attach one project's paperwork to every other project using that part.

---

## Permissions

Procurement uses feature grants and lifecycle permissions together:

| Action | Required grant |
|---|---|
| View stock availability | `stock.view` |
| Reserve from stock or remove a reservation | `stock.reserve` |
| Create a purchase order from requirements | `procurement.order` |
| Cancel a purchase order | `procurement.order` |
| Receive purchase-order lines into stock | `procurement.receive` |

The contextual Procurement ribbon appears only when the selected row represents a requirement,
purchase order, or order line and the user holds a relevant grant. The API enforces the same
requirements even when called directly.

Grants answer whether someone may use the operation at all. Lifecycle transition permissions
still decide whether that group may move this particular requirement or order through its current
state. A transition with no permission rows is open to everyone; adding the first permission row
restricts it to groups granted Allow.

The Setup Wizard seeds **Purchasing** with `procurement.order`, **Warehouse** with
`procurement.receive`, and the appropriate planning and warehouse roles with `stock.reserve`.

---

## API reference

| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/api/wid/{wid}/purchase-orders/from-requirements` | Create purchase orders from selected requirement lines, one per vendor |
| `POST` | `/api/wid/{wid}/purchase-orders/receive` | Receive lines into a stock location |
| `POST` | `/api/wid/{wid}/purchase-orders/cancel` | Cancel a whole order or named lines |
| `POST` | `/api/wid/{wid}/stock/reservations` | Reserve stock against a requirement |
| `POST` | `/api/wid/{wid}/stock/reservations/release` | Release a reservation |
| `GET` | `/api/wid/{wid}/stock/reservations/by-item/{itemEntityId}` | Existing reservations for an item |

---

## Setting up procurement

1. Apply the **Engineering Project** template in the Setup Wizard — it seeds the material requirement, purchase order, stock and required vendor document categories with their lifecycles.
2. Attach **Create Material Requirement** to the engineering transition that signals an item is ready to buy, and complete its settings (target category, project category, lifecycle).
3. Attach **PO: Add to On Order** and **PO: Release from On Order** to the purchase-order lifecycle transitions.
4. Create your stock locations, and confirm buyers can reach the receiving location.
5. Set **Preferred Vendor** on library items so requirements inherit a vendor instead of being skipped.

---

## Related

- [Share a Purchase Order with a vendor](../workflows/vendor-purchase-order.md) — PO PDF, QR link, applicable documents, and required uploads

- [Stock management](stock.md) — positions, ledger, reservations and movement types
- [Lifecycle definitions](../admin/lifecycle.md) — transitions, criteria and automations
- [Automations](automations.md) — how the built-in procurement automations are configured
- [Categories](../admin/categories.md) — category behaviours, including Material Requirement and Purchase Order
- [Workspace setup](../getting-started/workspace-setup/index.md) — what the Engineering Project template seeds

Project BOM positions can add RVD requirements or record reasoned exclusions. MR creation freezes the decisions, and each PO line receives the included checklist with pinned provenance. See [Project RVD requirements](../workflows/engineering-project-rvd-requirements.md).

RVD uploads use an administrator-selected submission state by identity and publish durable upload notifications for document/owning-occurrence subscribers. See [supplier uploads](../workflows/engineering-supplier-document-uploads.md).

The [PO-line documentation status](../workflows/engineering-po-documentation-status.md) live panel evaluates frozen RVD requirements through an editable read-only script. It requires accepted current evidence and cannot silently treat a missing/deleted checklist as complete.

[Subscription proposals](../workflows/engineering-subscription-proposals.md) use administrator-configured scripts and personal consent. Seed examples offer delivery-completion watches to Sales and supplier-upload watches to Quality when a PO is issued.
