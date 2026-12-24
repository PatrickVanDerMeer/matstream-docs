# Sales and Quality — Choose automatic PO-line subscriptions

MatStream can offer a personal subscription after a configured lifecycle change. Users choose whether to follow the record and can remember their answer for future proposals from that rule and transition.

## Answer the question

When the proposal appears, choose:

- **Yes, subscribe** to follow the record.
- **No, thanks** to decline this proposal.
- **Remember this answer** to use the same choice for that rule and lifecycle transition in this workspace.
- **Ask me later** to postpone the prompt without saving an answer.

Proposals are created by the configured event and can wait until the user next opens MatStream. They do not automatically create proposals for every historical order.

Users need the relevant workspace membership, group membership, record access and subscription permission. Accepting a proposal grants no additional access. A changed rule configuration can ask for consent again.

## Change your remembered answer

1. Open the account menu → **Settings → Subscription Proposals**.
2. Find the question and its lifecycle change.
3. Choose **Ask each time**, **Always accept** or **Always decline**.
4. Select **Save this choice**.

A remembered answer controls future and pending proposals. Manage existing watches separately in **My Subscriptions**. Declining a new prompt does not cancel an existing subscription.

## Existing subscriptions

Accepted watches on the same record combine the relevant event filters while preserving their delivery choices. A delivery watch and an RVD upload watch remain distinct events. Existing broader manual subscriptions keep their own settings.

A goods-delivery-complete message concerns receipt progress. It does not confirm supplier-document acceptance or payment approval.

## Administrator setup

Under **Configuration → Automations**, maintain the relevant subscription proposal scripts, such as the Sales delivery and Quality document proposal rules.

Configure triggering transitions and categories, target records, included children, recipient groups, watched event or states, delivery channels, duration, own-change handling and prompt wording under **SubscriptionProposal**.

Attach rules to the intended lifecycle transitions and leave them disabled until configuration is complete. For PO-line RVD messages, enable **System Settings → RVD uploads → Notify owning occurrence subscribers**.

The editable script can refine the selection within the configured scope. Personal consent and ordinary record access still apply. Disabling a proposal rule prevents new proposals without deleting existing watches or personal preferences.
