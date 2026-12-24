# Quality — Check PO-line documentation status

Use **Documentation Status** to see whether a purchase-order line has the current accepted files required by its agreed supplier-document checklist.

## Review the line

1. Open the **Purchase Order Line** and its **General** tab.
2. Find **Required vendor documents → Documentation Status**.
3. Read the result and the list of missing or unresolved requirements.
4. Open **RVD** to inspect the files and record the authorised acceptance or rejection decisions.
5. Choose **Refresh status** after an upload, decision, reopening or file removal.

The panel reads current evidence when opened or refreshed. Refresh an already open panel to see another person's recent changes.

## What the result means

| Result | Meaning |
|---|---|
| Missing documents | At least one required evidence file is missing |
| Awaiting acceptance | Files are present but some still need acceptance |
| Rejected documents | A requirement has been rejected and needs attention |
| Complete | Every included requirement has its current file and an accepted state |
| Review checklist | The captured checklist or its matching requirement records need review |

Acceptance without a file is incomplete. Replacing an accepted file requires review of the replacement. Deleting a required row does not waive the obligation.

The result uses the checklist captured from the [project RVD decisions](engineering-project-rvd-requirements.md). An explicitly empty agreed checklist can be handled according to the administrator's policy; a missing checklist needs review.

## Administrator configuration

Open **Configuration → Automations → Purchasing: Evaluate RVD documentation**. Review the PO-line and RVD categories, snapshot property, accepted and rejected states, empty-checklist policy and displayed wording under **DocumentationStatus**.

The editable evaluation script can change presentation and add checks. It cannot mark missing required evidence Complete. Maintain the **PO documentation status** editor's label, grouping and visibility through **Property Definitions** and category properties.

The display is a current evaluation rather than an ordinary stored status field for grid filtering. Users need access to the line and its evidence; inaccessible files cannot simply be ignored.

Continue with [Complete a PO line](engineering-po-line-completion.md).
