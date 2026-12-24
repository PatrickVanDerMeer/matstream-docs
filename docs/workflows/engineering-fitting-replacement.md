# Engineering — Replace a rejected or incorrect fitting

Use a non-conformance to coordinate replacement material while keeping the original demand, purchase and quality history visible. Receipt of a replacement does not by itself approve it for use.

## Record the problem and protect production

1. Create the non-conformance and describe the defect, required disposition and responsible owner. Attach the supporting evidence.
2. Link the original Material Requirement, purchase-order line and affected Production Prerequisite.
3. Confirm the replacement quantity, unit and required date.
4. Set the affected prerequisite hold so the material cannot qualify production as ready.

## Obtain the replacement

Move the non-conformance through the configured **Replacement Required** transition. Where its automation is enabled, MatStream creates the replacement Material Requirement while retaining the original demand, pinned item version and required-document checklist.

Follow the normal supplier selection and purchasing process. Record actual receipts against the replacement purchase line. Move from **Awaiting Replacement** to **Arrived** only when the required replacement quantity has arrived.

## Inspect and prepare pickup

1. Inspect the replacement and record the acceptance evidence and any required supplier documents.
2. Keep **Replacement Hold** set while a concern remains unresolved.
3. Check the allocation to the configured Material Requirement and reserve the matching physical item version. Avoid counting the same goods against both original and replacement demand.
4. Enter clear **Pickup Instructions**, including where the goods can be collected.
5. Use the transition to **Ready for Pickup** when the receipt, inspection, allocation, instructions, hold and document checks qualify.

The configured allocation may point to the original Material Requirement. Check this before reserving stock. Production collects only the replacement quantity; this process does not issue the complete production BOM.

## Administrator configuration

Maintain non-conformance fields, reference pickers, permissions and lifecycle criteria through the normal editors. Configure the replacement automation's mappings, allocation policy, required supplier documents and pickup checks. Keep quantity and version checks aligned with the purchasing and stock process.

Continue with [Collect the replacement and resume work](engineering-resume-production.md).
