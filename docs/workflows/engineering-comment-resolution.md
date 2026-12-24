# Engineering — Resolve client comments and link the reissue

Use the **Document Review Response** to record who handles the client's comments, what was changed and which drawing versions and replacement Transmittals address them. The original decision, comments and returned PDF remain read-only evidence.

## Assign and investigate

1. Open the Transmittal's **Review Responses**, select the response and choose **Open details**.
2. Read the comments and returned file, including any corrected submission.
3. Under **General → Engineering resolution**, choose **Resolution Owner**.
4. Acknowledge receipt and move the response to **In Progress** through **Change State**.
5. Record the intended and completed work in **Engineering Disposition**. Explain comments that need clarification or require no change.

## Link the revised drawing

1. Complete the technical work and upload the revised PDF through the drawing's existing version process.
2. On the response's **Revised Drawings** tab, choose **Link existing** and select the drawing.
3. Check its revision and captured version. Open the linked file to confirm the evidence.

With version capture enabled, later drawing changes do not alter this evidence. To capture a newer version deliberately, remove the relationship and link the intended version again. Removing a relationship does not delete the drawing.

## Link replacement transmittals

1. Prepare the replacement packages for the required recipients.
2. On each replacement, use **Supersedes Transmittals** to link the earlier issue.
3. On the response, use **Replacement Transmittals** to link the replacement records.
4. After issue, ensure the links capture the issued versions rather than earlier draft versions.

Reverse links under **Client Responses**, **Replacement Issues** and the drawing's **Client Comment Responses** help people follow the history. These links provide traceability; they do not populate issue lines, generate PDFs or distribute documents. Earlier portal links continue serving their original packages.

## Check and close the work

Where the workspace uses the handling check, save the disposition and evidence, then move to **Ready for Check**. The checker reviews the response and linked work, completes **Resolution Checked By**, **Resolution Checked On** and **Resolution Evidence Checked**, then moves to **Verified** and **Closed** as appropriate.

Return the response to **In Progress** if further work is required. The evidence confirmation records a human check; review the actual files and issue status before confirming it.

Technical review and release remain in Inventor/Vault. This traceability process does not introduce another mandatory engineering release gate.

## Administrator configuration

Maintain handling fields, permissions and lifecycle criteria through the category and lifecycle editors. The **Client comments ready for check** automation controls the notification group and wording. Configure version capture on the relationship tabs and assign checking responsibilities to the appropriate workspace groups.

Continue with [Update and reissue drawings](engineering-reissue-drawings.md).
