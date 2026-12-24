# Engineering — Prepare as-built documents and record final handover

The final handover brings together the approved documents describing the delivered work. MatStream checks the dossier, captures the issued files and records the client's acknowledgement against that exact package.

## Prepare the deliverables

Collect the actual as-built drawings, BOM, required supplier documents, inspection reports and manuals specified by the contract. Confirm that files, revisions, approvals and project scope are correct. A complete register alone does not establish that the technical content is correct.

## Create and review the package

1. Create a Transmittal under the project and select the same **Document Project**.
2. Choose **Issue Purpose → As Built**, the client distribution channel and the issue details.
3. Set **Final Handover Package** and select **Handover Production Order**.
4. In **Handover Documents**, select the required records and choose **Add selected documents**. Use the filter and **Choose columns** to review them.
5. Set **Handover Section** on each issue line. Open the captured files and confirm their versions.
6. After reviewing the contractual scope and complete register, set **As-built Scope Reviewed**, save and choose **Check handover**.

The selection can include project-linked supplier and inspection evidence as configured. Resolve missing sections, unsuitable states, unavailable files, wrong-project references and unmet production or warehouse-receipt conditions.

## Issue and share

Move to **Ready to Issue** and generate the Transmittal PDF for the current saved version. Inspect it, then move to **Issued**. Regenerate after changing the selection, classifications, header, template or preparation state.

Share the issued package with the named client reviewers. Enable package review, downloads and the intended expiry. The portal must permit all required document categories. Later Library uploads do not change the issued files; further evidence requires a reviewed replacement issue.

## Obtain acknowledgement

The client opens the named share, reviews the files and selects **Whole package** in the response form. They choose the appropriate permitted response state and submit.

The configured policy determines which states qualify and whether one or all assigned reviewers must acknowledge. Individual document approvals do not acknowledge the whole dossier. The response must relate to the exact share and issued package.

## Record final handover

1. Open **Check handover** on the Transmittal.
2. Select the actual client share and review its acknowledgement count and remaining checks.
3. When everything qualifies, choose **Record final handover**.

The record retains the issued package, document versions, sections, production reference, client acknowledgement and responsible person and time. Retrying the same recording reuses the existing evidence. Later link expiry does not erase the historical handover.

Amendments require a replacement issue and the applicable acknowledgement. Complete physical dispatch, invoicing, payments and project closure separately.

## Administrator configuration

In **Automations → Project: Evaluate as-built handover**, configure section names and requirements, document categories and states, production and receipt conditions, acknowledgement and download policy, responsible groups and labels. Keep **Handover Section** options aligned with those section names. Maintain the recording action under **Project: Record final client handover**.

Use **Categories**, **Property Definitions** and **Display Tabs** for fields, permissions and document-selection scope. Configure the issue criteria in **Lifecycle Definitions**, and the dossier layout in **Print Templates**. Portal and review settings control externally visible categories, the As Built purpose, whole-package responses and notifications.

Under **System Settings → Workspace Defaults → Workflow evidence**, maintain the read-only Memo mapping for final handover. Preserve earlier recorded evidence when changing future policy.
