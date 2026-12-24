# Engineering — Build the project BOM

The bill of materials, or **BOM**, describes what the project needs to build. A project position links a reusable Library item to its use in this project, including the required quantity and unit.

## Add the assembly

1. Select the intended project location in **Explorer**.
2. Choose **Library** and find the required assembly.
3. Select the assembly item and choose **Add Selected**. Check that you selected the assembly rather than its drawing file.
4. In the quantity-and-unit review, enter the required quantity and confirm the correct unit.
5. Expand the inserted assembly and review its components and subassemblies.

Check quantities in the units actually used. Pieces, lengths and other units describe different requirements; selecting a unit does not convert an entered quantity.

## Review the structure and drawings

1. Use **Columns** to show useful fields such as Description, Position, Quantity, Unit, Revision and State.
2. Check that each component belongs beneath the correct parent assembly.
3. Check the quantities, units and linked item versions.
4. Identify which positions will be manufactured and which will be purchased.
5. Open the related drawings and compare them with the BOM.
6. Record customer-specific information on the appropriate project positions or documents.

Include a subassembly once in the intended structure. Adding it separately at project level as well can create duplicate demand.

Engineering maintains and approves the design in the authoring system, such as Inventor/Vault, and publishes the matching drawing and BOM information to MatStream. Changes to reusable Library designs should follow the engineering revision process.

Continue with [Plan dates and payment milestones](plan-the-project.md).
