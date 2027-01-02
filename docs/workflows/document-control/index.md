# Document Control Workflow

Follow an outgoing document from reservation to revision and resubmission, or collect the documents a supplier must deliver.

| Path | What it covers |
| --- | --- |
| [Engineering Documents](engineering-documents/index.md) | Your team's documents, their Client issue, returned comments and revised issue |
| [Vendor Documents](vendor-documents/index.md) | Required Vendor Documents on Purchase Orders, uploads and acceptance |

## Complete outgoing-document walkthrough

1. [Set up a training workspace](setup.md).
2. [Reserve or upload the project documents and set Owner](organise-documents.md).
3. [Add documents to Client and plan the submission](distribution-channels.md).
4. [Create the Document Index List with its own template](document-index.md).
5. [Release the definition and File Occurrence](release-documents.md).
6. [Create the draft transmittal](prepare-transmittal.md).
7. [Transmit and check the recorded issue](transmit-documents.md).
8. [Share the package and submit a review in the portal](share-and-review.md).
9. [Find the returned PDF and Owner's follow-up task](record-returns.md).
10. [Start the next revision, correct, release and resubmit](review-and-reissue.md).

The examples use the sample project's **Client** channel and `P00001-DI-001.pdf`. Use the names and generated numbers actually shown in your workspace. An administrator may have customised categories, fields, ribbons and lifecycle states.

## Supplier documents

After the outgoing flow, follow [Vendor Documents](vendor-documents/index.md). This requires Purchasing configuration and an issued Purchase Order containing document requirements. The **Supplier Documents** ribbon in Document Control brings those requirements together across the workspace.

## What the history protects

A transmitted package keeps the exact document versions issued and its covering PDF. A later drawing change does not change an earlier share. Reviews identify the issue the client reviewed, and a new submission gets a separate review when a return is required. Keep these records rather than deleting the previous issue to start again.

<!-- AI: This is the canonical user workflow for the current channel-based setup. The execution/bug-hunting plan is internal-docs/document-control-acceptance-run.md, outside published docs. Documentation describes intended current behavior, not proof that the full end-to-end browser run has passed. Use MatStream.API/docs/category-purposes-and-workflows.md for maintained architecture decisions. -->
