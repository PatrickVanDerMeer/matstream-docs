# Create a Purchase Order from Material Requirements

**Department: Procurement.** Turn confirmed demand into a linked supplier PO, review it, and issue it for Incoming Goods. Creating or issuing a PO does not receive stock.

<a class="concept-video" href="../media/department-workflows/MatStream-Procurement-Workflow.mp4" target="_blank" rel="noopener noreferrer" aria-label="Watch Create a PO from Material Requirements walkthrough (opens in a new tab)">
  <span class="concept-video__thumbnail">
    <img src="../images/department-workflows/procurement-03-review.jpg" alt="Create a PO from Material Requirements walkthrough" width="320" loading="lazy">
    <span class="concept-video__play" aria-hidden="true">▶</span>
  </span>
  <span class="concept-video__caption">Watch Create a PO from Material Requirements walkthrough</span>
</a>

## Before you start

Sales has [confirmed the customer order](create-sales-order.md), or stock replenishment has raised an MR. You need purchasing permissions and access to the requirements, articles and suppliers. Review source, supplier price, currency, unit and ordering text.

For stock items, **Stock Unit**, **Is Stock Item**, **Minimum Stock Qty** and **Maximum Stock Qty** govern replenishment. Both limits are needed: minimum is nonnegative and maximum exceeds minimum. The background job considers **On Hand − Reserved + On Order** and can buy more than one customer order's shortage to restore the maximum. See [automatic stock replenishment](../features/stock.md#automatic-stock-replenishment) if a requirement is missing.

For a normal Sales Order requirement, Procurement uses the article's configured supplier source by default. If the administrator enables reviewed supplier selection for Sales Orders, select a supplier source and agree its terms on the MR before creating the PO. Once a source has been explicitly selected, its agreed version and terms must remain valid; MatStream does not silently switch to another source. Engineering Project requirements keep their configured supplier-selection review process.

## 1. Review the Material Requirements

Open **Purchasing → Pending Material Requirements (MR)**. Select the requirements to buy and check their quantities, state, source and originating Sales Order or replenishment demand. The example MR requests **4 pc** for **SO-2026.0002**.

![Selected four-piece MR and Procurement commands](../images/department-workflows/procurement-02-command.jpg)

## 2. Create the Purchase Order

Choose **Procurement → Create Purchase Order**. Review the selection and **Merge identical items into one order line** option. When enabled, quantities are summed and the earliest date is retained; each requirement remains tracked separately.

Click **Create purchase order**, then inspect created orders, skipped rows and warnings. MatStream creates one PO per **supplier and currency**. Resolve missing source information for skipped requirements rather than assuming everything was ordered.

![Create Purchase Order selection and merge option](../images/department-workflows/procurement-03-review.jpg)
![Created PO-2026.0002 covering one requirement](../images/department-workflows/procurement-04-created.jpg)

## 3. Review the supplier order

Open the new order under **Purchasing → Open Purchase Orders**. Check vendor, ordering company, supplier contact/email, delivery and invoice addresses, currency and commercial terms. On **Lines**, review quantity, unit, supplier price and ordering text.

The example buys **4 pc × EUR 15.40 = EUR 61.60**. Supplier cost is separate from the customer's selling price.

![Supplier order header and addresses](../images/department-workflows/procurement-05-header.jpg)
![Four supplier pieces at EUR 15.40 each](../images/department-workflows/procurement-06-lines.jpg)

## 4. Issue the Purchase Order

Close details, select the **PO header**, and choose **Change State → Issued → Apply**. Check the transition result.

![Purchase Order issue transition](../images/department-workflows/procurement-07-issue.jpg)

Issuing and sending are separate actions. When using the vendor-portal Word template, follow [Share a PO with a vendor](vendor-purchase-order.md) to prepare the share before generating that document. Review the issued PDF and send it through your purchasing process. The demonstration does not create a vendor share or send an invitation.

## Result and handoff

The supplier PO is **Issued** and its outstanding quantities are visible. Give Incoming Goods the PO reference and delivery information, then follow [Receive a complete supplier delivery](receive-warehouse-goods.md).

A customer cancellation does not automatically cancel the supplier order. Coordinate commitment changes with Sales.
