# Document Control — Find the returned review

A client return belongs to the issued document the client reviewed. It does not replace the working drawing.

## Find the response

1. Open the document's Client membership and select **Review Responses**.
2. Open the numbered review, for example `P00001-RVW-00001`.
3. On **General**, check its state, **Reference Name**, **Description**, **Comments**, reviewer and submission date.
4. Open **Attached File** to view the client's actual marked-up PDF.
5. Check **History** if the reviewer supplied a correction.

The number identifies the review record. **Reference Name** identifies the reviewed document and issue; **Description** records the client's decision. A new submission creates a separate review, keeping an earlier task connected to the earlier return.

<!-- AI: Retain the issued version/revision and source occurrence in review context. Return updates the existing expected entity, not a newly allocated review number. Verify the response's attached stored file, not just its filename or the original issued PDF. Returned files are created directly under the Distribution Channel; optional Returned Documents filter folders are views, not storage destinations. -->

## Open the Owner's follow-up task

1. Find **Process returned review …** in the Owner's task list or the review's **Tasks**.
2. Open **General** and read **Description**.
3. Follow **Related item** to the review. Check **Project reference** and **Project Task reference**.
4. Read the returned PDF and comments before deciding what drawing changes are needed.

The configured review transition creates the task. The project File Occurrence's Owner takes priority over the Library document's Owner. The drawing's **Project Task reference** is used when available; the seeded fallback is **Engineering**.

**Related item** is a normal reference to the same review and follows its latest version. It does not switch to a new review from a later submission.

<!-- AI: Set Assignee Task description template and project/budget-task mappings remain administrator configurable. Do not replace the reference with structural parenting or change timesheet rollup ownership. A saved portal response without its configured task is an automation failure: investigate/repair the missing side effect without resubmitting or deleting the saved review. -->

## Allow a correction to the same return

An authorised user can open the transmittal's **Manage access**, find **Document returns**, choose **Reopen for correction** for the document and record the reason. The responsible reviewer can then submit the correction. Earlier evidence remains in history.

Reopening corrects the response to the same issue. It is different from sending another drawing revision for a new review.

Continue with [Review comments and reissue](review-and-reissue.md).
