# AI Assistant (MatStream AI)

MatStream AI answers questions about how to use and configure MatStream using the published help documentation. It can receive the name of the screen you are using to help select relevant guidance. With a workspace selected, your company's own AI key and workspace data allowed by the company Owner, it can also search readable entity metadata and version history. It cannot change workspace records or configuration.

## Your company's AI key

The company **Owner** can add the company's own Claude API key in MatStream Manage under **Settings → AI**. It is used by all workspaces of the company, and Anthropic bills the company for it. The key is tested before it is saved, stored encrypted and never shown again. The Owner can replace or remove it, and sees whether its last use worked.

| | Company has a key | No key |
|---|---|---|
| Help questions | Answered | Answered, up to 50 a day per workspace |
| Workspace data questions and lifecycle drafts | Answered | Not available |
| Workspace instructions and conversation history | Used | Not used: each question stands on its own |

If a company key stops working, for example because it was revoked or has no credit, help questions are still answered without it and the answer says that the key isn't working. Without a workspace, help questions are limited to 50 a day per user. The limits can differ per server.

## Opening the assistant

The AI button requires the `ai.use` grant and AI must be enabled on the server. The system Administrators group has every grant; ordinary role groups need this grant assigned deliberately by an administrator.

Click the floating **MatStream AI** button to open the chat panel. Drag its top bar to move it, or drag an edge or corner to resize it; this browser remembers both. Ask a question and press Enter or Send. Close and reopen the panel to continue while the same panel instance remains loaded. Use **Clear conversation** to start again. Do not rely on the conversation surviving a browser reload or a new session.

## What the assistant can answer

Ask how to perform a task, configure a feature, or understand a message. For example:

- "How do I attach an automation to a lifecycle transition?"
- "What is the difference between a version and a revision?"
- "How do I search text inside a Word attachment?"
- "How do I save long text as a reusable template?"

The assistant retrieves relevant sections of the help and uses those sections to answer. Documentation answers use the help pages. Workspace data answers use a separate read-only query path described below; they do not inspect configuration definitions, stock balances, or document contents.

## Screen context

The assistant knows which screen you are on, for example Explorer, Library or **Configuration > Categories**. It reads this each time you send a question, so you can leave the chat open while you move around. In the user and group dialogs it also knows which dialog is open.

It uses this to find the right help and to guide you:

- If what you ask for is done on another screen, it tells you which screen to open.
- If your question can mean two things, it asks which one you mean. Asked on Categories, "How do I create a new folder?" can mean a folder in [Explorer](explorer.md), or a new category of the [Folder family](../admin/categories.md).

An empty chat shows the screen, for example *I know you are working in Explorer*. The assistant does not see what is on the screen or what you have selected.

## Workspace instructions

Workspace administrators can tell the assistant how this workspace works under **Configuration → System Settings → AI → Assistant → Assistant instructions for this workspace**, for example: "We release parts from the project screen." or "Call parts articles." Up to 4,000 characters. New workspaces start with a short example that you can change or remove.

They are used only when the company has its own AI key.

Help answers follow these instructions and can use them as facts about your workspace. Answers about workspace records use them only for wording and language; facts about records still come from the records. Instructions do not change permissions.

Every workspace member can read the instructions, and they are sent to the configured AI provider, also when data queries are disabled. Don't enter passwords, prices or confidential details.

Workspace administrators can also select **Add to workspace notes** under an answer in the web app. It opens the instructions with the cursor on a new line. Type a general rule or preference and select **Save**. Nothing is copied from the question or answer. Don't include record details, prices or names that not every member may see.

## General instructions

MatStream also gives the assistant general instructions for every workspace, covering style, terminology and answer length. Where they differ from your workspace instructions on wording or language, your workspace instructions apply.

## Improving a help answer

MatStream's help editors see **Improve answer** under help answers. They describe what was wrong or missing, review a proposed change to one help page, edit it if needed and select **Publish**. The text is then public on this help site and used for the next question. If the page changed in the meantime, publishing is refused until a new draft has been reviewed. Improve answer is not offered on answers about workspace records.

## Question history and rating

With a workspace selected in the web app, questions and answers are saved so they can be rated. Notices, such as the message that the company needs its own key, are not saved. Use 👍 or 👎 under an answer. After 👎 you can add a note.

Others see a question only when you send it. A question that was sent can no longer be re-rated.

Saving is always on and there is nothing to set up. Unrated questions are kept 365 days and rated questions 730 days. Expired questions are removed once a day. Removing a workspace removes its history. History is not part of workspace backups.

## Send a poor help answer to MatStream

After 👎 on a **help** answer, **Send to MatStream** shows your question, your note, the answer and its help pages. Nothing is sent until you confirm. MatStream uses it to improve the help. Your name, company and workspace are not added, so check the text for names or details you don't want to send. It can be sent once, and MatStream cannot reply to you. Answers about workspace records can never be sent.

It is always available for help answers. MatStream keeps what was sent for 365 days at most.

## Sources and verification

When the answer cites retrieved documentation, **Sources** contains links to the corresponding pages on MatStream Help. Sources appear only when the answer includes a citation; an answer without citations may have no Sources section. Open documentation sources to check prerequisites, settings and limitations before following instructions. Workspace answers show entity IDs in Sources so you can find the records in MatStream.

## Workspace data and actions

With a workspace selected, you can ask questions such as:

- "Show me released parts."
- "Find projects named gas dome."
- "Show the version history of entity 123."
- "Who created this entity?" when the current screen supplies its entity ID.

The server translates the question into an allowed search or history query and reads through the normal entity services. You need both `ai.use` and entity-read permission; entity access restrictions still apply. Only permitted metadata is supplied to the configured AI provider: names, categories, lifecycle states, versions, revisions, version authors and dates, and version reasons. Custom property values and file contents are excluded.

The company Owner sets **Allow AI to use workspace data** and **Maximum workspace records per question** in MatStream Manage under **Settings → AI**. They apply to all workspaces of the company. Data use is allowed by default, for users who already have the required grants, with at most 25 records; the limit can be 1 to 100. Turn it off if workspace records should not be sent to the AI provider; questions about using MatStream remain available.

Answers cover the returned readable records, not a guaranteed workspace-wide total. A limited result includes a notice; narrow the name, category, or lifecycle state for a more specific result. An empty result does not prove that records do not exist elsewhere in the workspace.

Version authors are not proof of approval. Approval audit logs, stock balances, task planning, custom-property analysis, document contents, and date-range aggregates are outside this query path. Use the corresponding feature view to inspect those records. The assistant cannot save settings, execute scripts, change lifecycle states or perform other actions on your behalf.

## Documentation freshness and limitations

Help answers depend on the documentation version configured on the server. A local documentation edit is not immediately available to the assistant: the configured GitHub branch must receive the change and the server's documentation cache must refresh. Website publishing must also complete for source links to show the same content.

The assistant may not find every relevant section. If the help does not establish an answer, supply more detail or consult an administrator; do not treat an inferred capability as a supported feature. New local code may also be newer than the deployed application.

## Related

- [Quick start](../getting-started/quick-start.md)
- [Configuration overview](../admin/configuration/index.md)
- [Automations](automations.md)
