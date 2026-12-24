# Purchasing — Hand ordered requirements to project procurement

When a Material Requirement (MR) becomes **Ordered**, the configured handover updates its linked project BOM position to the appropriate procurement state. This lets the project team follow purchasing progress from the project structure.

## Follow the handover

1. Review and release the exact Library item version used by the project.
2. Set the project BOM position through its configured engineering and purchasing-release route.
3. Review the resulting MR's source, required quantity, unit and date.
4. [Select the supplier and agree the terms](engineering-supplier-selection.md).
5. Create the purchase order and check that the MR becomes Ordered.
6. Open its linked project position and review the resulting lifecycle and state.

The MR's **Requirement Source** identifies the position to update. The handover belongs to that project position; it does not move the reusable Library design into procurement.

If the handover reports a failure, read its automation message and resolve the missing permission, switch or mapping. Repeating a completed handover recognises an already matching lifecycle and state.

## Administrator configuration

Under **Configuration → Categories → BOM Position → Lifecycles → Switches**, configure the permitted switch from the engineering release state to the procurement lifecycle. Review its direct-change option, permissions and criteria.

Under **Lifecycle Definitions → Material Requirement Lifecycle**, select the transition into Ordered and review its **Switch Source Lifecycle** automation. Configure the target lifecycle and target state for this workspace.

Configure delivery handovers separately where required. The lifecycle switch and transition still enforce their ordinary permissions and criteria.

Return to [Order the materials](engineering-project/purchase-materials.md).
