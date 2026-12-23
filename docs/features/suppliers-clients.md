# Suppliers, clients and addresses

Use **Supplier** records for businesses you buy from and **Client** records for businesses you sell to. The Setup Wizard creates separate Definition categories for them. **Company** remains available for your own company and parties that have not been classified.

## Create a supplier or client

1. Open **Library → New**.
2. Choose **Supplier** or **Client**.
3. Enter a name, complete the contact and commercial details, and save.

If a business has both roles, create two records. Library names must be unique across the workspace, so use distinct names such as **Acme (Supplier)** and **Acme (Client)**. Each record has its own contacts, addresses, documents and history.

The standard **Vendor** picker and an item's **Suppliers** tab search Supplier records. The **Client** picker searches Client records. Document-control party pickers can include Company, Supplier and Client. Administrators can change these filters in the relevant property definition or display tab.

## Named addresses

A company's addresses live only in its **Addresses** tab; the company form itself has no address fields. Open the party's **Addresses** tab and choose **New**. Type a descriptive label, such as **Main office** or **Warehouse Tilburg**. The label helps colleagues distinguish locations; it is separate from the postal address.

Enter the complete postal address in **Address**, including a department line if needed. Choose the **Address Type**, which says what the address is used for:

| Address Type | Used for |
| --- | --- |
| **All** | Every purpose. Use it when the company has one address. New addresses start as All. |
| **Main office** | The head office. A Purchase Order uses the supplier's Main office (or All) as supplier address. |
| **Delivery** | Where goods go. Sales Orders and Projects use it as delivery address. |
| **Invoice** | Where invoices go. Sales Orders, Projects and Invoices use it as invoice address. |
| **Office**, **Warehouse**, **Other** | Other locations. Not chosen automatically. |

An address has one type. When one address has two purposes, for example a main office that is also the invoice address, right-click it and choose **Duplicate**, then give the copy the other type.

When you choose the Client on a Sales Order, Project or Invoice, MatStream fills its addresses from that client's Addresses tab:

1. The address the client's previous Sales Order (or Invoice) used, with the address text as it is now.
2. Otherwise the only address whose type fits: **Delivery** or **All** for the delivery address, **Invoice** or **All** for the invoice address.
3. When several addresses fit and nothing points to one, the address stays empty. Choose it in **Delivery Address Selection** or **Invoice Address Selection**, which list only that client's fitting addresses.

The address text is copied onto the document and stays editable there, so a one-off address can be typed in. Changing a company address later does not change documents that already have their address: an issued order or invoice keeps the address it was sent to. On a Purchase Order the same happens for your own delivery and invoice address when the **Ordering Company** is chosen, and for the supplier address when the **Vendor** is chosen.

An administrator can change the Address Type choices in **Configuration → Property Definitions**. Which types fill which address is set in the automation's parameters (**Configuration → Automations**, for example **Sales Order: Fill Addresses From Client**, Mappings → Types).

Company Address records are direct occurrences owned by the party. Setup makes them visible in Library search. Filter the Library to **Company Address** and use **Parent** and **Path** to identify the party that owns each result. See [Library search](library.md#finding-occurrences).

## Upgrade an existing workspace

After deploying the updated applications, rerun the applicable configuration in **Manage → Setup Wizard**. The final **Separate suppliers and clients** step creates the two categories from the shared company configuration and adds missing properties and tabs. Each category can then be configured independently through **Configuration → Categories**. Keep its Supplier or Client business role when changing the display name.

Existing Company records marked only **Is Supplier** or only **Is Client** move to the corresponding category. Their entity IDs, contacts, addresses and existing links stay attached. Records marked **Is Own Company** stay in Company.

A Company marked as both client and supplier is preserved and listed in the setup warnings. Create separate records and review its sales and purchasing references before moving links to the appropriate record. Unclassified companies also stay in Company.

Setup upgrades recognizable standard picker filters. Custom administrator filters remain unchanged; review them if they still search only Company. Existing category settings and property overrides are preserved when setup is rerun.

## Related

- [Workspace setup](../getting-started/workspace-setup/index.md)
- [Categories](../admin/categories.md)
- [Procurement](procurement.md)
- [Sales Orders](sales-orders.md)
