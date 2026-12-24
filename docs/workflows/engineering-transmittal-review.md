# Engineering — Review an issued package and return comments

The document portal lets the client record a decision against an issued document and return comments or a marked-up PDF. Engineering receives a saved response linked to the issue being reviewed.

## Submit a document response

1. Open the shared link and sign in with the invited email address.
2. Open the issued document. Download it if you need to mark up the PDF in another application.
3. In **Document responses**, choose the appropriate **Response state** from the available decisions.
4. Enter comments and attach the returned PDF where the selected decision requires them.
5. Choose **Submit and change state**.
6. Check the confirmation and **Submitted responses** to see what was recorded.

A response refers to the issued version. It does not replace the source drawing. Where enabled, the client can also submit a response for the whole package.

## Engineering receives the response

Open the Transmittal's **Review Responses** and read the decision, comments and returned file. Subscribed users receive notifications where they have the required access.

The submitted client decision and returned evidence remain separate from Engineering's handling fields and states. A corrected submission creates further evidence while earlier responses remain available. Continue with [Resolve client comments](engineering-comment-resolution.md).

## Administrator configuration

Open **Configuration → System Settings → Document reviews** and configure **Client chooses response lifecycle state**. Map the response category and properties, permitted response states and purposes, and the comments or PDF required for each decision.

Maintain the allowed scope, visibility, attachment rules and prompt wording there. Configure notification subscriptions for drawings, issue lines or Transmittals and any additional recipient groups. In **Lifecycle Definitions**, give the intended external group permission to use the review transitions.

The available decisions should describe the client's review outcome. Engineering's later work must retain that original decision rather than overwrite it.
