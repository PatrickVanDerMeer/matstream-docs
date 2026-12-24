# Work Preparation — Review project RVD requirements

A **Required Vendor Document (RVD)** is a document the supplier must provide. Review the item's requirements on the project BOM position before creating its Material Requirement (MR).

## Review the project checklist

1. Open the project BOM position and **Required Vendor Documents**.
2. Use **Choose columns** to show **Required for Procurement** and **RVD Change Reason**.
3. Check the requirements against the project agreement.
4. Add any additional requirement by selecting its reusable Library definition.
5. For a requirement that does not apply, keep its row, clear **Required for Procurement** and enter the reason.
6. Review the checklist before releasing the position and creating the MR.

Deleting a requirement is not a recorded exclusion. Use the inclusion choice and reason so the team can see the agreed decision. Project-specific decisions leave the shared Library requirements unchanged.

## What the MR and PO retain

MR creation captures the included requirements, reasoned exclusions and their source versions. Review the decision in **RVD Requirements Summary**.

When a purchase order is created, each line receives upload records for its included requirements. These identify the captured requirement versions; they do not carry over another document's uploaded file or acceptance decision.

Later changes to the project checklist do not silently rewrite an existing MR or PO. Review commitments and follow the authorised cancellation, replacement or change process when the agreement needs to change.

## Administrator configuration

Open **Configuration → Automations → Purchasing: Prepare Agreed Supplier Terms → Parameters** and review **ProjectRvd**.

Maintain the category and property mappings, inclusion defaults, whether additions or exclusions are allowed, required exclusion reasons and summary wording. Configure field labels, read-only summaries, tabs and edit permissions through the ordinary configuration editors.

The configured process uses one enabled RVD occurrence category and one applicable ProjectRvd policy. Missing or invalid mappings block procurement with a message, so review configuration rather than substituting today's Library checklist for an existing agreement.

Continue with [Select a project supplier and agree terms](engineering-supplier-selection.md).
