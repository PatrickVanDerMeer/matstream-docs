# Project team — Release the documents

The project **File Occurrence** and linked Library **definition** have their own states. Check both before issuing a document.

1. In **Engineering Documents**, select the document and open **Actions → Change State**.
2. Choose **Show Children** when needed to display the linked definition.
3. Check the name, revision and current state on each row. The definition row identifies its Library version.
4. Select **Released** for the definition and File Occurrence if both still need release.
5. Resolve blocking messages in **Check**, including a missing **Owner**.
6. Review both selected rows before **Apply**.
7. Check the success or failure result for each row, then close the dialog.

An already released definition need not be released again. If a project record refers to a particular version, check that version rather than assuming a later Library release satisfies it.

The standard release check requires Owner on document definitions and File Occurrences. An inherited Owner can satisfy it. Permissions and administrator-added checks still apply.

<!-- AI: Use shared Change State permissions/dependency processing; release required children before parents. Honor pinned versions and retain historical files/links. Do not release an unrelated latest definition to satisfy a pinned dependency. Success/failure icons belong in Check and the first column remains selection. -->

Continue with [Prepare a transmittal](prepare-transmittal.md).
