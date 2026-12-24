# Engineering and Work Preparation — Release the design for purchasing and production

Release the approved project positions so purchasing and production work from an identified design version and a reviewed set of requirements.

## Review the required supplier documents

**Required Vendor Documents (RVDs)** are documents the supplier must provide, such as drawings, manuals or certificates.

1. Open the project BOM position and its **Required Vendor Documents** tab.
2. Check the requirements against the project agreement and the intended use of the item.
3. Add any additional project requirements.
4. For a requirement that does not apply, clear **Required for Procurement** and enter the **RVD Change Reason**. Keep the row so the decision remains visible.
5. Review the checklist before creating the material requirement.

The checklist is captured with the material requirement and carried into the purchase-order line. Later project edits need an explicit review of affected orders; they do not silently change the agreed supplier checklist.

## Release the project position

1. Confirm that the design review is complete and the correct drawing revision is available.
2. Select the intended BOM position in the project, rather than a shared catalogue row in Library.
3. Check its quantity, unit, **Supply Method** and **Required By Task**.
4. Use **Change State** to follow the configured route through **Engineering Ready** to the appropriate purchasing or production release.
5. Read the checks and resolve any blocking messages before applying the transition.
6. Open the resulting **Material Requirement** or **Production Order** and check its source, item version, quantity and unit.

A **Material Requirement (MR)** records what the project needs. In the configured full-demand process it records the complete requirement, reserves available compatible stock and leaves only the shortage to purchase.

A **Production Order** records work to manufacture a project assembly. Release preparation identifies the engineering version to use; the configured follow-up actions create the relevant work records.

Check both the state-change result and any automation message. If a follow-up action fails, resolve that error before treating the handoff as complete. Early purchasing requires the agreed authorisation, even when the final client review is still in progress.

Continue with [Order the materials](purchase-materials.md).
