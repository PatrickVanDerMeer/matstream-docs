# Engineering — Release project assemblies

Release a project BOM position for purchasing or production using the approved engineering version. This keeps the project's handoff separate from the reusable Library design.

## What is released?

- The **Library definition** is the reusable item and its engineering revision.
- The **project BOM position** records this project's quantity, unit and handoff state.
- The **Production Order** records the manufacturing work created from that project position.

An inherited BOM row becomes an independent project position when release preparation needs to change it. The selected engineering version is then pinned to that position. Creating a Production Order does not start the physical work.

## Release the project position

1. Complete the technical review and release in the authoring system, and publish the matching drawing revision.
2. Select the intended BOM position in the project in **Explorer**.
3. Check its linked item version, quantity and unit.
4. For purchasing, review its Supply Method, Required By Task and required supplier-document checklist.
5. Use **Change State** to follow the configured route through **Engineering Ready** to the appropriate purchasing or production handoff.
6. Resolve blocking messages and apply the transition.
7. Check the resulting Material Requirement or Production Order, including any automation message.

A successful state change and a successful follow-up action are separate results. Resolve reported automation errors before treating the handoff as complete. Release a position in its project context rather than changing a shared catalogue BOM row.

## Workspace administrator — choose the release transitions

1. Open **Configuration → Lifecycle Definitions** and edit the relevant lifecycle.
2. Select the source state, open **Transitions** and select the release transition.
3. Enable **Materialize project BOM position and pin engineering version before this transition** where the handoff requires it.
4. Review the transition's **Permissions**, **Criteria** and **Automations**.
5. Configure the production-order or material-requirement automation's category, destination and field mappings under **Automations**.

Release preparation identifies the project position and engineering version. Its configured follow-up automation creates the work record. Administrators choose which transitions perform these actions.

## Set Required Date and verify material requirements

Set the project's **Required Date** through its details, then connect material needs to the appropriate project tasks or milestones. Follow [Material Requirement dates](engineering-material-requirement-dates.md) and check the resulting requirements under **Purchasing → Pending Material Requirements (MR)**.

Return to [Release the design for purchasing and production](engineering-project/release-for-production.md).
