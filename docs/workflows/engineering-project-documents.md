# Engineering — Select documents for a transmittal

For the current channel-based Document Control setup, follow the [complete workflow](document-control/index.md). This page describes an additional configurable engineering workflow; its tab names, preparation states and explicit PDF-generation actions may differ from the standard walkthrough.

Use **Project Documents** to choose the drawings and other files that belong in a project transmittal. The saved **Document Issue Lines** form its issue register.

## Select the documents

1. Open a draft Transmittal and check that **Document Project** refers to the correct project.
2. Open **Project Documents**. The list shows eligible project documents, including documents reached through the assembly and BOM.
3. Adjust the available filter and use **Choose columns** to show the details you need, such as revision and version.
4. Select the required documents and choose **Add selected documents**.
5. Open **Document Issue Lines** and review the saved selection. Remove anything that does not belong in this issue.

The candidate list is limited to the configured project scope and your read permissions. Changing its filter does not remove existing issue lines. Adding the same document version again reuses its existing line.

## Check the selected versions

With **Pin displayed versions when added** enabled, each line retains the version selected at that moment. Open the files and check their contents and title-block revisions. A revision property alone does not prove that the attached drawing has the correct revision.

Save current edits before refreshing the list. If a newer drawing must be issued, deliberately update the selection and check the captured version before generating the covering PDF.

## Administrator configuration

In **Display Tabs**, configure the Transmittal's **Project Documents** tab: project document selection, eligible categories and definition-link paths, issue-line category, preparation states, editable filter and starting columns. Configure version pinning to match the issue process. Normal category, tab and document permissions still apply.

Continue with [Generate the transmittal PDF](engineering-transmittal-pdf.md).
