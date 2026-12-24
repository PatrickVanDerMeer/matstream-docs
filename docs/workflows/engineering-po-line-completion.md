# Purchasing and Quality — Complete a PO line automatically

A PO line qualifies as **Complete** when its full ordered quantity has arrived, its required current supplier documents are accepted and **Completion Hold** is clear.

## Follow the workflow

1. Receive the goods through the normal warehouse process and record the actual quantities.
2. Have the supplier upload the required documents to the line's RVD records.
3. Quality reviews each required file and records its acceptance or rejection.
4. Open **General → Technical completion** on the PO line.
5. Read **PO Line Completion**, including the quantity, documentation result and reason the line qualifies or is blocked.
6. Save edits before using **Refresh status** to read the evidence or **Recheck completion** to apply a permitted state change immediately.

The configured background process also evaluates saved evidence. An eligible managed line moves from **Awaiting evidence** to **Complete**, with its history recording the change.

## If evidence changes

A corrected receipt, increased ordered quantity, replaced or missing document, or saved hold can return a managed Complete line to Awaiting evidence. Read the displayed reason and resolve it through the appropriate workflow.

Use Completion Hold for an unresolved technical restriction. Clearing it permits a fresh evaluation; it does not by itself establish that the other requirements are complete.

Technical completion, payment eligibility, payment approval and actual payment remain separate decisions.

## Administrator setup

Under **Configuration → Automations**, maintain the configured PO-line completion evaluator and its **PoLineCompletion** parameters. Review category and documentation mappings, hold property, managed lifecycle states, event/reconciliation choices and displayed reasons.

Under **Lifecycle Definitions**, maintain the allowed transitions, permissions and live completion criterion. Assign the appropriate lifecycle to the intended records through the normal category and record controls.

The background executor needs the required internal membership, record access and transition permissions. Invalid configuration or inaccessible evidence must be investigated rather than treated as completion. Disabling the automation stops future automatic updates without rewriting existing states.

See [Payment milestones](engineering-payment-milestones.md) for the separate commercial process.
