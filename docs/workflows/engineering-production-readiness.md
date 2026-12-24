# Production — Check readiness and the start date

**Ready to start** means a production order's saved prerequisites currently qualify. **Production start date reached** means its scheduled date has arrived, even when work is blocked. Neither message starts production or changes its lifecycle state.

## Define the operation's prerequisites

1. Open the Production Order and select its **Production Planning Activity** from the same project.
2. Open **Prerequisites → New → Production Prerequisite**.
3. Select either **Required Material Requirement** or **Preceding Production Order** for each row. Use records from the same project.
4. For material, choose whether **Require Accepted Supplier Documents** applies. Use **Prerequisite Hold** for material or work that must not be used.
5. Review the complete list, save it and set **Prerequisites Reviewed**. Use **Production Hold** when the whole operation must be blocked.

The responsible team must check that the list covers the operation. MatStream does not infer a complete production BOM from a few manually entered prerequisites.

## Read and act on the result

Save edits, then open **General → Production Readiness**. **Refresh readiness** reads the saved evidence. **Evaluate and publish** also records the result and produces eligible subscription updates.

Read each blocker. Material readiness depends on the configured quantity, physical stock, matching item version, reservation and any required issue or supplier-document evidence. Preceding operations have their own completion and receipt requirements. Resolve holds only when the underlying reason has been addressed.

Keep the original planning target separate from the achievable forecast. When delivery or dependency dates change, recalculate and publish the planning result. A warning that the start date has arrived is a prompt to review the order, including its blockers.

## Opening stock and pinned item versions

Stock must identify the item version required by the order. Under **Inventory → Stock → Adjust**, review **Item version** and select the revision that actually matches the physical goods.

Unidentified stock cannot establish that a pinned revision is available. Ask Warehouse to review mixed revisions, existing reservations and the physical stock before making documented corrections. Selecting a convenient revision without checking the goods would misstate readiness.

## Administrator configuration

Maintain prerequisite fields, permissions and layout through **Categories**, **Property Definitions** and **Display Tabs**. In **Automations → Production: Evaluate readiness**, configure the script, mappings, relevant states, reconciliation, messages and warning settings. The executor needs access to the evidence it evaluates.

The readiness-update and start-date-warning automations control subscription proposals and recipients; users manage their remembered choices in **User Settings**. Under **System Settings → Workspace Defaults → Workflow evidence**, configure the read-only Memo used for published readiness evidence. Configuration changes preserve earlier recorded snapshots.

Continue with [Start or resume production](engineering-resume-production.md).
