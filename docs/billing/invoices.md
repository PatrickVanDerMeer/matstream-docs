# Company invoices

Open **MatStream Manage > Companies**, select the company and use **Company invoices**. The company Owner and company Admins can view invoices and download PDFs. A workspace role alone does not grant billing access.

Invoices belong to the company subscription. Creating several workspaces does not produce extra subscriptions, quotations or recurring invoices. Hosting is charged once per company according to the configured plan.

## Quotations and invoices

A purchase that requires payment creates a quotation. When payment is confirmed, the quotation is retained and a separate paid invoice is created. The list shows the invoice with a link to its quotation. Recurring invoices are generated seven days before the billing date.

| Status | Meaning |
|---|---|
| Draft | Document is being prepared |
| Issued | Ready for payment or scheduled collection |
| Paid | Payment recorded |
| Failed | Payment failed |
| Cancelled | No longer an active payment request |

## Pay an issued document

The payment link opens `/pay/…` in Manage. The token identifies that document and can be forwarded to the person responsible for payment. Review the document, amount and due date, then continue to the provider's checkout.

Paid capacity activates only for the matching live quotation. Duplicate payment notifications cannot activate it twice. Late payments on expired or cancelled quotations are recorded for reconciliation and cannot activate a replacement purchase.

## Non-payment

The billing job sends failure notices and reminders. An unpaid quotation expires after the configured workflow's overdue period and its proposed change is withdrawn.

For recurring non-payment, the company is downgraded to Free: paid seat capacity is reset and recurring billing stops. Nothing is automatically deleted or locked by this workflow. Existing editors keep editing. New workspaces or new distinct editors are refused when the company is at or above the corresponding Free limit.

Archiving one workspace does not cancel company invoices or stop company billing. See [Workspaces and your account](workspaces-and-account.md).
