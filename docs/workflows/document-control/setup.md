# Set up Document Control

Use a workspace reserved for testing when learning the complete process. Keep existing workspaces and their history.

1. In **MatStream Manage**, create or select the intended workspace and open its **Setup Wizard**.
2. Select **Document Control Configuration**. For a training workspace, also select its **Sample Data**.
3. Leave unrelated features unselected.
4. Choose **Next** and inspect **Review** before starting.
5. Choose **Apply** and wait for setup to complete.
6. Open the workspace in MatStream and find the sample project in **Explorer**.

With sample data, look for **Engineering Documents**, **Document Control Folder** and **Client**. Generated project and transmittal numbers may differ from earlier examples.

## Check the starting point

- Open a sample document on **General** and identify its project record, linked Library document, Owner, state and revision.
- Open **Client** and check its document list and recipient settings.
- Open **Document Control** from the sidebar for the workspace-wide register.
- Use **Awaiting Reviews** in Explorer to find expected client responses.
- Administrators select the **Document Review Response category** through **Document Control → Settings (admin)**.

Setup installs useful starting configuration. An administrator can customise it; rerunning setup should preserve those changes.

## Add Purchasing when testing supplier documents

Install **Purchasing configuration** separately for the supplier-document walkthrough. Leave Purchasing sample data off unless you deliberately want that sample scenario. The Supplier Documents view needs an issued Purchase Order with document requirements before it can show rows.

<!-- AI: Development uses existing localhost/PMSoftware and localhost/MatStream only; all worktrees share those databases. Resolve workspace/category/property IDs from this run. Do not copy IDs, sign-in identities or timestamps from workspace 179. Document Control alone must not install Purchasing implicitly. Keep feature configuration and sample-data choices separate. -->

Continue with [Organise the project documents](organise-documents.md).
