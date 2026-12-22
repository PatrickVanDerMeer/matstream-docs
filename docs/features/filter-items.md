# Filter Items & Snapshots

A **filter item** is a saved query that lives in the Explorer tree. Instead of re-building the same search every time, you place the question in the structure where it belongs — "all pressure equipment on this project", "every drawing awaiting approval" — and everyone who opens it sees the same list, presented the same way.

A **snapshot** freezes that list, so a released document register means something a year later.

---

## What a filter item is

A filter item is an entity like any other, created from a category with the **Filter Item** behaviour. Its query definition and its column layout are stored on the entity itself, so they travel with it.

In the tree it behaves differently from a normal child on purpose:

- It is **excluded from BOM counts and Uses tabs** — a filter placed in an assembly is not part of that assembly.
- Opening a Filter Folder shows matching entities inside it in Explorer. These are live query results, not copied or moved documents. Double-clicking the filter opens its assigned detail tabs.

---

## Creating one

1. In the Explorer, right-click the folder or occurrence the filter should live under.
2. Choose **New** and pick a Filter Item category.
3. Name it for the question it answers.
4. Configure the criteria and scope in the dialog that opens.
5. Set the columns you want everyone to see, and save.

---

## Search scope

Scope is the setting that decides *where* the filter looks, and it is worth choosing deliberately.

| Scope | Searches |
|---|---|
| **Explorer subtree** | All descendants under a configured start path, including linked Library definitions when enabled. |
| **Definition BOM** | Follows definition links from placed occurrences, then recurses through library BOM children. Finds definitions that have not yet been materialised as occurrences. |
| **Workspace** | Ignores placement entirely and searches every entity. Useful for manager-level views across projects. |
| **Parent subtree** | Self-anchoring — searches the subtree of wherever the filter itself is placed, resolved when the query runs. |

Subtree filters traverse every level, including branches that have never been expanded in Explorer. **Include linked Library definitions and their descendants at every level** is enabled by default and can be changed in **Edit filter**, including the administrator's Display Tab filter editor. **Definition BOM** always follows these links. Category and property criteria select results after traversal, so a non-matching assembly does not hide a matching drawing below it.

Traversal respects the versions selected by pinned/latest-released BOM links, avoids duplicate entities and terminates cyclic relationships. Live result rows continue to show current document metadata; use pinned issue lines or snapshots for a historical register. Snapshot and traceability links do not extend the searched tree.

### Why Parent subtree is useful

With **Parent subtree**, one filter category can be dropped into any project and scope itself to that project, with nothing to configure per instance. Define "open non-conformances" once, place it in every project, and each copy reports on its own project.

!!! warning "A Parent subtree filter must be placed somewhere"
    A filter using this scope that sits at the root — with no parent segment in its path — matches **nothing**, deliberately. The alternative would be an empty path prefix, which matches every placed entity in the workspace and looks convincingly like a working filter.

---

## Filter Folder ribbon

Opening a folder with **Filter** behavior automatically selects its own **Filter** ribbon. **Edit filter** opens the saved scope, category and property criteria directly from Explorer, without selecting a result row or opening the folder's detail tabs. Save updates the folder's instance filter and reloads its results; Cancel leaves the saved criteria unchanged. Existing column selections and other filter settings are preserved.

The same command is available on the **Document Control** ribbon and preserves the selected channel/view when criteria change. Workspace administrators can change the ribbon label, edit-button label and command visibility under **Configuration → System Settings → Configure contextual ribbons**, selecting Filter or Document Control. Filter editing requires entity update permission; server-side permissions and lifecycle restrictions still apply.

## Document Control filter folders

For a document register in Explorer, use a **Folder** category with **Document Control** behavior. Administrators can create or copy a filter category under **Configuration → Categories**, choose this behavior, and retain a Filter Result display tab for its saved criteria. Create an instance from **Explorer → New → Filters** beneath a project. Use **Parent subtree** and select document/drawing categories to make it a project document register; linked Library definitions are included when enabled.

Document Control uses a **folder with a check mark** as its default behavior icon. The category's icon remains administrator-configurable; the icon picker includes **Controlled folder** in the Folders group. Existing custom category icons are preserved unless an administrator changes them.

Opening this folder selects its **Document Control** ribbon. Select a **Distribution Channel**, then choose:

- **All**: every result matching the saved filter, regardless of membership.
- **Members**: matching documents already assigned to that channel.
- **Non-members**: matching documents not assigned to that channel.

Membership views are evaluated before server paging and counting. Channel choices are limited to readable channels in the folder's owning project. Until a channel is chosen, All remains available and Members/Non-members are disabled. Leaving the folder clears the temporary channel/view selection; it does not change the saved query or memberships. The ordinary Filter Result dialog continues to show the saved query rather than this temporary Explorer view.

**Add to Distribution Channel** initially selects the channel chosen in the ribbon, when the user can edit it. Assigning documents refreshes the results, so newly assigned documents leave a Non-members view. Existing memberships are reused.

This assignment command belongs to Document Control behavior. Ordinary Filter Folder views and their Filter Result dialogs do not show it.

Administrators can enable/disable and rename the ribbon, selector and membership-view labels under **Configuration → System Settings → Configure contextual ribbons → Document Control**. Each filter's category, criteria and columns remain configurable. This first increment does not add submission planning or return history.

## The Filter Result display tab

The same filter mechanism is also available as a display tab. An administrator adds a **Filter Result** tab to a category, and every entity of that category shows the filtered list in its own context.

Filter criteria support stored properties and base fields such as Name, Version, Revision, Category, Lifecycle and lifecycle state. A lifecycle-state criterion is evaluated by the current backend; it is not silently ignored. When using Photo Gallery results, **Include photos attached to entities in this scope** includes scoped entities' media attachments.

Use the tree placement when the list is a thing people navigate to. Use the display tab when the list is an aspect of a record — the documents belonging to this equipment item, the requirements raised for this project.

---

## Project spare-parts lists

Engineering setup provides a **Project Spare Parts List** filter folder targeting **Spare Part Requirement** occurrences. Its **Parent subtree** scope makes one category reusable beneath different projects.

Spare requirements are outside the BOM, so the filter reaches them through their owning project occurrences. Results use effective values, including local overrides and project-only requirements, rather than adding Library recommendations as duplicate demand. Service-period and quantity criteria use the effective property values.

Add **Requirement Owner**, **Service Period**, **Spare Quantity**, **Spare Unit**, **Installed Quantity** and **Total Required Quantity** for a traceable list. Total Required Quantity multiplies the effective spare quantity by the owner's installed quantity. Rows are not automatically consolidated or converted between units.

Shared inherited BOM lines do not have independent spare requirements until they become project copies. Review this limitation before treating a list as the complete installation demand. See [Spare parts](spare-parts.md) for the workflow, override rules and source-revision behaviour.

## Export to Excel

Use **Export Excel** above a Filter Result grid, or the Explorer **Export → Excel** action while viewing a live filter folder. The export retrieves matching rows across all pages and uses the selected columns and headings, including effective project spare quantities.

The export applies read permissions and preserves part numbers as text and quantities as numbers. Its limit is **100,000 rows**; MatStream reports an incomplete export if the result exceeds that limit. Narrow the filter and export again for a complete file.

---

## Snapshots

By default a filter is re-evaluated every time it is opened, so it always reflects the current state. That is right for a working list and wrong for a record.

A **snapshot** captures the membership at a point in time and pins it. The entities that were in the list stay in the list, even if they are later revised, moved or would no longer match.

### Capturing one

Snapshots are captured by lifecycle transition, not by a button, so the freeze happens at a defined moment in a controlled process.

Attach the **Capture Filter Snapshot** automation to the transition that releases the filter's revision. On that transition MatStream recomputes the membership and pins it to the released revision.

The typical use is a document register: the filter lists the documents in scope while the package is being assembled, and releasing the package freezes exactly which documents were in it.

---

## Permissions

A filter item is an entity, so it obeys the same rules as any other: category permissions, lifecycle-state permissions and entity-level grants all apply. The results are filtered by what the viewer is allowed to see — two users opening the same filter can legitimately see different rows.

---

## Related

- [Explorer](explorer.md) — placing filter items in the tree
- [Display Tabs](../admin/display-tabs.md) — adding the Filter Result tab to a category
- [Categories](../admin/categories.md) — the Filter Item category behaviour
- [Automations](automations.md) — configuring Capture Filter Snapshot on a transition
- [Search](search.md) — full-text search, which filters combine with

## Create your own filter folder

Every workspace provides a reusable **Filter Folder** category. In Explorer, choose **New**, open **Filter Items**, and select **Filter Folder**. Name the new item and configure its scope, categories, and filter rules. Save the filter on that item: another Filter Folder can use completely different criteria without changing the shared category.

Sales Order setup also creates **Sales → Open Sales Orders**, excluding shipped and cancelled orders across the workspace. You can edit its saved query; rerunning setup preserves an existing configuration.
