# Document Control — Transmit and send the package

**Transmitted** records what was issued. Sharing gives recipients access to that recorded package. Complete both when delivering through the portal.

## Transmit

1. Select the saved draft and open **Actions → Change State**.
2. Select **Transmitted** for the transmittal.
3. Use **Show Children** if you need to inspect documents and release dependencies.
4. Review the selected rows, then **Apply**.
5. If MatStream reports a problem, correct it and try again. A blocking check must not leave the transmittal partly transmitted.
6. Check the result in **Check** and close the dialog after success.

Submission checks run automatically during this transition. **Preview submission** is optional: use it to inspect proposed dates, versions and deadlines before transmitting. Opening it is not required for a valid submission.

## Check the recorded issue

Open the transmittal and check **Actual Submission Date**, its issued document list and **Return Deadline**. Open the final covering PDF when available. If PDF creation is queued, refresh after processing finishes.

The deadline follows the channel's return period and day-counting method, starting on the day after submission. Later Library changes do not replace the exact versions recorded in this package.

For documents whose Submission Code requires a return, an **Awaiting Response** review is created now. It does not wait for the client to upload a response. Use **Awaiting Reviews** to follow what is outstanding.

<!-- AI: Use the normal numbering engine with the seeded project-prefixed Highest existing number scheme. ExpectedDocumentReviewService creates/reuses an expected review per issued context; retries must not duplicate it. Do not mutate earlier pins. A queued job is not proof of completed PDF generation: inspect saved output and failures. -->

Continue with [Share the transmittal and review it in the portal](share-and-review.md).
