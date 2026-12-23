# Create and confirm a Sales Order

**Department: Sales.** Create a customer order, check its prices and stock demand, confirm it, and prepare its invoice document. This workflow ends with the handoff to Procurement and Warehouse.

A Sales Order is the customer's demand. Its lines connect the ordered articles, quantities and prices to the same entity structure used throughout MatStream. Categories, lifecycle states and permissions determine who can change each part of the order.

!!! tip "Confirmation is a handoff"
    Confirmed means the order and its demand have been recorded. It does not mean the goods have arrived, been picked, or been shipped.

## Find open orders

Open **Sales → Open Sales Orders** to see Sales Orders across the workspace, excluding **Shipped** and **Cancelled** (also **Canceled** in workspaces using that spelling). This is a live filter folder. Its query is saved on that folder entity, and setup reruns preserve your edits.

The standard **Sales Order Lifecycle** has **Draft → Confirmed → Shipped**, with **Cancelled** available from Draft or Confirmed. Keep an order Confirmed until all quantities are packed for shipment.

## Before you start

In **manage.matstream.com**, create or select your workspace and open **Setup Wizard**:

1. Select **Sales Orders Configuration**. For a practice workspace, also select **Sales Orders Sample Data**.
2. Clear the other templates if you only want the Sales Orders setup.
3. Click **Next**, check the selected items, and click **Apply**.
4. Wait for **Setup complete**, then click **Open MatStream**.

The setup provides the order categories, lifecycle, pricing, stock locations, and purchasing configuration. Sample data includes articles, suppliers, and a sample EUR price list.

Choose the customer from the **Client** category. Supplier records are separate, even for a
business that has both roles. See [Suppliers, clients and addresses](suppliers-clients.md).

![Wizard review with only Sales Orders configuration and sample data selected](../images/sales-orders/setup-review.jpg)

Your user needs the appropriate permissions for sales, warehouse, or purchasing work. Articles should have the correct stock unit, stock settings, and prices before you use them on an order. An article without a Stock Unit uses the workspace default, initially **Piece (pc)**; save the article to commit that choice. Selecting pc on an order line alone does not configure the article's stock unit. Administrators can change **Default Stock Unit** in System Settings.

## 1. Create a Sales Order

In **Explorer**, open **Sales → Sales Orders** and create a **Sales Order**. It starts in **Draft** and receives an order number automatically.

Enter the order date, external order number, order source, delivery address, and currency. Select the appropriate **Price List** if you use price-list pricing. The seeded order sources are **Website** and **Manual**; choosing a source records where the order came from.

## 2. Add the order lines

Open the order's **Lines** tab and add articles from the Library. For each line, review the quantity, unit, and unit price. MatStream calculates the line total and shows the order total at the bottom of the list.

Check the prices and delivery address while the order is still in Draft. Save the order with **Save and Close** before confirming it.

For example, the sample article **100.080.420** has a unit price of **EUR 16**. Ordering **2 pc** gives a line total of **EUR 32**.

![Sales Order header with a sample reference, delivery address, and price list](../images/sales-orders/order-header.jpg)

![Saved order line showing the sample article and ordered quantity](../images/sales-orders/order-lines.jpg)

## 3. Review stock availability

On the **Lines** tab, open **Stock → Stock availability**. Review the required quantity, available stock, reservations, and shortages for each article.

Available stock means stock on hand minus existing reservations. Correct any unit or configuration errors before confirming the order. Reviewing this window does not itself reserve stock.

The **Sales Order — Stock availability** window shows one row per order line:

| Column | Meaning |
|---|---|
| Article | The ordered article |
| Required | The quantity the line needs, in the order unit |
| Available | On-hand minus reservations, in the stock unit. It can be negative. |
| Reserved for this line | What the order will reserve for this line |
| Shortage | The part of the requirement that stock cannot cover |
| Material Requirement Qty | The quantity a Material Requirement will be raised for. Stock items show **—**, because their shortage goes through stock replenishment instead. |
| Stock unit | The unit the stock is held in |
| Status | A note for the line, or an error such as a missing unit |

Stock items reserve the full remaining order demand; other articles reserve available stock and raise requirements for the shortage. Use **Refresh** to recalculate after you change a line or stock changes, and **Close** to leave the window.

## 4. Confirm the order

Close the order details, select the Sales Order in Explorer, and choose **Change State**. Set its **New State** to **Confirmed**, click **Apply**, and check the result.

MatStream confirms the lines and handles their stock demand:

- **Stock items:** reserves the remaining order demand. Shortages are handled through stock replenishment; available stock can become negative.
- **Other articles:** reserves available stock and creates Material Requirements for the shortages, beneath the relevant order lines.

Confirmation records demand; it does not mean that every article is physically ready to ship.

## 5. Create the Sales Order invoice document

The setup also provides **Sales Order - Draft Invoice - A4 Portrait**. Select the Sales Order in Explorer, open **Export**, choose this template, and generate a **PDF** or editable **Word** document.

It fills the order reference, delivery address, article descriptions, ordered quantities, unit prices, line amounts, currency, and net order total. It uses the full ordered quantities, not the quantities in one partial shipment.

The document is marked **DRAFT INVOICE**. Complete and verify the seller and customer billing details, invoice number and date, tax/VAT, total payable, and payment details before issuing. These details are not calculated by the template. Generating it does not create an accounting invoice or mark the order as paid.

!!! note "Invoice document and accounting invoice"
    The standard template creates a **draft full-order invoice**. Generating it does not post an invoice, calculate VAT, record payment, or ship goods. Your invoicing process must complete and approve the billing details before issue.

## Result and next department

The Sales Order is **Confirmed**, its lines and prices have been reviewed, and the draft invoice document can be prepared. Keep the Sales Order number available when following up with other departments.

| Department | Next workflow |
|---|---|
| Procurement | [Arrange missing stock](../workflows/arrange-missing-stock.md) |
| Warehouse receiving | [Receive goods into the warehouse](../workflows/receive-warehouse-goods.md) |
| Warehouse dispatch | [Open orders, picking, packing and sending](../workflows/pick-pack-send.md) |

If an unshipped order will not proceed, Sales can change it from **Draft** or **Confirmed** to **Cancelled**. Cancellation releases its reservations; it does not undo a previous shipment or automatically cancel a supplier's PO. Coordinate purchased goods with Procurement.


### Client addresses

Sales Orders setup adds **Sales Order: Fill Addresses From Client** to **Configuration > Automations** and attaches **Run Property Script** to the Sales Order **Client** property. Selecting a Client fills the Delivery Address and Invoice Address from the client's **Addresses** tab: first the address the client's latest Sales Order used (by address record, so a later edit of that address comes along), otherwise the only address whose **Address Type** fits (**Delivery** or **All**, **Invoice** or **All**). When several fit, the address stays empty and the address pickers list only that client's fitting addresses. A new Sales Order created with its Client already filled runs this once when it opens. Changes are shown in the editor; Save commits them and Cancel discards them. See [Suppliers, clients and addresses](suppliers-clients.md#named-addresses).

The default lookup orders by Sales Order Date descending, then entity ID descending, excludes the current order, and checks read permissions. Administrators can edit the JavaScript, the lookup, and the types per address (`Mappings`) in the automation's parameters. Setup reruns preserve the existing script, parameters, enabled state, and trigger settings.

The generic Property Change script host exposes the editor values through `matstream.entity.getProperty` and accepts only `setProperty` actions. An optional `Lookup` parameter contains `CategoryId`, `MatchPropertyDefId`, `PropertyDefIds`, and `Sort` (stored `pd_<id>` fields or `EntityID`). It matches the newly selected entity reference and supplies the latest matching row as JSON in `matstream.params.get("LookupRows")`. An optional `Children` parameter (`CategoryIds`, `PropertyDefIds`) supplies the rows placed under the selected entity, each with its `EntityID`, in `matstream.params.get("ChildRows")`. Lookup and child properties are redacted according to read permissions; output properties follow write permissions.
