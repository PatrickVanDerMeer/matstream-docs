# Engineering — Add the assembly to the project

Add a reusable Library assembly to the project, then review its bill of materials (BOM). The project position records how that assembly is used in this project.

## Insert the assembly

1. Select the intended project location in **Explorer**.
2. Choose **Library** and search for the required assembly.
3. Select the assembly item and choose **Add Selected**. Its drawing file is a separate record.
4. In **Review quantity and unit**, check the suggested unit and its source.
5. Enter the required quantity in the selected unit and choose **Confirm quantity and unit**.
6. Close the Library picker when you have finished adding items.

Cancelling the quantity review leaves that placement uncreated. Closing the Library picker afterwards leaves already added placements in the project.

## Add parts to a Library item's BOM

1. Open the item in the **Library** and go to **Bill of Materials (BOM)**.
2. In the empty last row, type at least two letters of the part's name and pause.
3. Click the part in the list, or use the arrow keys and press **Enter**. Use the magnifier to open the full Library search instead.
4. Check the quantity and **UoQ**. A new row starts with the part's Stock Unit, or the workspace's fallback unit.
5. Choose **Save & Close**.

<!-- AI: The list shows up to 20 Library items from the categories this tab allows. The default unit follows Configuration > System Settings > Units of Quantity > Library insertion defaults, and applies to Uses lists with a UoQ column. -->

## Review the BOM and subassemblies

1. Expand the assembly in the Explorer grid.
2. Use **Columns** to show Description, Position, Quantity, Unit, Revision and State as needed.
3. Check each component's quantity, unit and parent assembly.
4. Expand manufactured subassemblies and review their components as well.
5. Open related drawings and check that they match the intended structure.
6. Identify the positions to manufacture and those to purchase.

A drawing or required-document row is not another material demand. Include each subassembly once in the intended structure to avoid duplicate demand.

To correct a placement, select it and choose **Actions → Quantity and unit**. Enter the quantity in the unit actually selected; changing the unit does not convert the number for you.

## Administrator setup

Under **Configuration → Categories → Assignment Rules**, maintain the rule that assigns inserted Library articles to the appropriate project category, such as **BOM Position**. Review its parent category, source categories, enabled state and rule order. Matching source categories are explicit selections; related categories are not included automatically.

Under **Configuration → System Settings → Units of Quantity → Library insertion defaults**, configure whether to use the item's assigned Stock Unit, a fallback unit, quantity review and a required unit. Save the insertion defaults. These choices affect new placements; existing quantities and units need an explicit review.

Continue with [Plan material needs against a milestone](engineering-milestone-planning.md).
