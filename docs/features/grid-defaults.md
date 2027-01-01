# Grids, columns & defaults

Every grid in MatStream — Explorer, Library, Uses, Where Used, History, Filter Results — remembers how you set it up. Grid state is a stored setting, not a per-session accident, and an administrator can decide what a brand-new user sees before they have set anything up at all.

---

## The three tiers

When a grid loads, it looks for its layout in this order and stops at the first thing it finds:

| Tier | Source | Applies to |
|---|---|---|
| **1** | Your own saved layout | Just you |
| **2** | The workspace default | Everyone who has never customised this view — including everyone added from now on |
| **3** | The built-in fallback | Used when neither of the above exists |

The consequence worth knowing: **changing the workspace default does not disturb colleagues who have already customised the view.** Their tier-1 layout still wins. It changes what new users see, and what anyone gets after a reset.

---

## What is stored

| Stored | Not stored |
|---|---|
| Which columns are visible, their order and widths | Columns hidden in the workspace but never shown |
| Sort order and page size | Your current row selection |
| Filters and grouping | |
| Frozen columns | |
| Number and date formats | |
| Splitter pane sizes and panel visibility | |

[Conditional formatting](#conditional-formatting) is not part of your layout: it is shared by everyone in the workspace.

Layouts store only what is actually shown, so a saved layout stays small and does not carry every property definition in the workspace along with it.

---

## Conditional formatting

Conditional formatting colors a cell when its value meets a condition. Use it to make late dates, missing values or differences stand out. You can set a background color and a text color, and make the text **bold** or *italic*.

Unlike your column layout, these rules are **shared**: everyone in the workspace sees the same colors. Only administrators who may change workspace settings can add or change rules. Everyone else can look at them.

### Add a rule

1. Right-click the column header and choose **Conditional formatting**. You can also choose **Column settings** and open the **Conditional Formatting** tab.
2. Select **Add rule**.
3. Choose a condition, and fill in a value if the condition asks for one.
4. Choose a **Background** color, a **Text** color, **B** (bold), **I** (italic), or a combination of these.
5. Select **Save & Close**.

To keep the normal color, choose **Default color** in the color window and select **OK**. A rule must change at least one thing.

You can add more than one rule to a column. MatStream tries them from top to bottom and uses the **first** one that matches, so put the most important rule at the top. Use the arrows to change the order, and the trash button to delete a rule.

Colleagues see a new or changed rule after they reload MatStream.

<!-- AI: Rules are stored in tbl_WorkspaceSetting, one row per workspace with WS_Key "grids:column-formats". WS_Value is JSON: grid layout key, then column field (property columns are "pd_" followed by the property ID), then the list of rules. Saving requires the AdminWorkspaceSettings permission; reading does not. Colors are theme color variables such as var(--app-cat-red), so they follow light and dark themes; the background is a 30% tint of the color. -->

### Conditions

The conditions depend on the kind of column.

| Column | Conditions |
|---|---|
| Date | is overdue, is before today, is after today, is within the next … days, equals, is before, is after, is between, is empty, is not empty |
| Number | equals, does not equal, is greater than, is at least, is less than, is at most, is between, is empty, is not empty |
| Yes/No | equals |
| Text | equals, does not equal, contains, starts with, ends with, is empty, is not empty |

Text conditions ignore capital letters. **Is within the next … days** includes today and the last day of the period.

**Is overdue** means the date is before today **and** the work is not finished:

- In most grids, an item is finished when it is in a final lifecycle state, such as released. A released item with an old date is therefore not colored.
- In the Document Control register, the forecast submission date is only overdue while the document has not been submitted. The return deadline is only overdue while the return is still open. Other columns there are never overdue.

Use **is before today** if you want to color every past date, finished or not.

<!-- AI: Condition numbers in the stored JSON (field "Op"): 0 equals, 1 does not equal, 2 contains, 3 starts with, 4 ends with, 5 greater than or after, 6 at least, 7 less than or before, 8 at most, 9 between, 10 empty, 11 not empty, 12 before today, 13 after today, 14 within the next days, 15 overdue. Rows are marked finished when the item version is in a lifecycle state flagged as final. -->

### Where rules apply

A rule belongs to one column on one screen. A rule you add in one place does not show in another place.

| Screen | A rule applies to |
|---|---|
| Explorer, Inventory and Purchasing | That column in folders of the same folder category |
| Library | That column in the Library |
| Uses tab | That column on that tab |
| Document Control register | That column, on all three views of the register |
| Search results | That column in that search window |

For example, a rule on a date column in a project folder does not color the same column in an engineering folder or in the Library. Add the rule again where you need it. Filter folders and document channels in Explorer keep their own rules, just as they keep their own columns.

The **History** and **Where Used** tabs have no conditional formatting.

<!-- AI: The scope of a rule is the key under which the grid saves its column layout, for example "grids:ExplorerOnDemand:cat16872:layout" (Explorer, folder category 16872), "grids:InventoryOnDemand:cat123:layout" or "grids:DocumentControl.Register:layout". Rules are not inherited between scopes. This is different from the conditional formatting inside Word print templates, which is set in Word. -->

---

## Saving and resetting

Open the **column chooser** on any grid and click the **gear**. Two actions are offered:

### Save as initial default (new users)

Stores the current settings as the workspace default. Users who have never customised this view — including everyone added from now on — will see it. Colleagues who already customised it keep their own.

### Reset to default settings

Discards your personal settings for this view and goes back to the workspace default. Affects only you.

In the column chooser, Reset previews the default in the grid first, so **Cancel** still works if it is not what you expected.

!!! note "Save as default is sometimes unavailable"
    The option is hidden where there is nothing to save it against — most commonly an Explorer grid outside a category folder, which has no tier-2 key of its own. Step into a folder that has a category and the option appears.

---

## Explorer layouts are per folder category

This is the part that surprises people. In the Explorer, your column layout is remembered **separately for each folder category**, not for the Explorer as a whole.

If your workspace has a *Project* folder category and a *BOM Folder* category, standing in a project shows one set of columns and stepping into its BOM folder shows another — each with its own widths, order and visibility. Change columns while in a BOM folder and you have changed them for every BOM folder, not for projects.

This is deliberate: a project folder wants Client, Milestones and dates; a BOM folder wants Part Number, Material and Manufacturer. Giving a folder type its own category is the supported way to give it its own view.

Folders with no category fall back to a single shared Explorer layout.

---

## Category visibility is per folder category too

The **Object Visibility** dropdown in the Explorer ribbon controls which entity categories appear in the grid — untick a category and its entities are hidden from the tree.

Like column layouts, this choice is scoped to the folder category you are standing in. A *Project* folder can hide Material Requirement lines while a buyer's folder shows nothing else, without the two settings fighting each other.

The same tier rules apply: an administrator can seed the visibility for a folder category as the workspace default, and any user can still override it for themselves.

---

## Seeding defaults for a new workspace

The practical sequence for an administrator setting up a workspace:

1. Create the folder categories that need their own view — *Project*, *BOM Folder*, and so on.
2. Stand in a folder of that category.
3. Set the columns, widths, order, sort and object visibility you want new users to get.
4. Column chooser → gear → **Save as initial default (new users)**.
5. Repeat per folder category and per grid that matters — the Library grid, the Uses and Where Used tabs, and History each have their own default.

---

## Related

- [Explorer](explorer.md) — the three-pane layout and the ribbon
- [Library](library.md) — the catalogue grid and its filters
- [Uses & Where Used](where-used.md) — relational grids using the same machinery
- [Display Tabs](../admin/display-tabs.md) — which tabs exist on a category, and their configured columns
- [Categories](../admin/categories.md) — creating the folder categories these settings are keyed to
