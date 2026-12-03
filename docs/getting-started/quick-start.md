# Quick start: your first project

Create a reusable Library item, create a project in Explorer, add tasks, book working and absence hours, and upload a drawing that belongs to the project.

Use your own names, or follow the examples below. You create the records yourself; this guide does not install sample data.

## Before you start

Open your workspace in MatStream and sign in with an **Editor** seat and permission to create items. Your administrator can check access if **New** or **Upload** is unavailable. See [Open MatStream](workspace-access.md) for help signing in.

New workspaces include **Item**, **Project** and **Task** categories. **Project** is a folder category with Project behavior; you do not need the Engineering Project setup to create one. Existing workspaces may need their administrator to add the category through **Configuration → Categories**.

The **Timesheet** screen is available independently of absence-budget configuration. Seeing the screen does not mean that a budget project, absence tasks or leave balances have already been created. For steps 4 and 6, your administrator must prepare the time settings and a drawing category described under [Administrator preparation](#administrator-preparation).

## 1. Create a reusable item in Library

1. Open **Library**.
2. Click **New** and choose **Item**.
3. Enter **Quick Start Item**, or a name meaningful to your team.
4. Save the item. If the details dialog stays open, close it.
5. Find the item in Library and open it to check its name and any details you entered.

**Check:** your item appears in Library. It is available for reuse across projects.

## 2. Create a project in Explorer

1. Open **Explorer**.
2. Select the workspace root, or the folder where you want to keep projects.
3. Click **New** and choose **Project**. If the button shows a favorite template, open its arrow to choose another template.
4. Enter **My First Project** and save.
5. Select the new project folder in the Explorer tree.
6. To use your Library item in this project, choose **Insert**, find **Quick Start Item**, and select it. Review the occurrence category offered by the insertion dialog and complete the insertion.

**Check:** the project appears as a folder, and its contents include an occurrence linked to your Library item. The Library item remains available for other projects.

!!! tip "Project is missing from New"
    Ask an administrator to check **Configuration → Categories**. Project must be enabled, use the **Folder** family and **Project** behavior, and be shown in the New dialog. An ordinary folder named “Project” does not provide project behavior.

## 3. Add tasks you can book hours against

1. Keep **My First Project** selected in Explorer.
2. Choose **New → Task** and enter **Design**. Save the task.
3. Repeat to create **Review**.
4. If your workspace has a **Planning** tab on tasks, open it to assign yourself and enter the planned dates. Save the changes.

Create these tasks **inside the project**. A task in Library is a reusable definition; the project needs its own task occurrence for execution and time booking.

**Check:** Design and Review appear inside the project. Keep the project and tasks in active, non-final lifecycle states while booking hours. Task assignments and project access can limit who can book.

## 4. Prepare general budget numbers for absence and internal time

Use one general budget project per year for hours that do not belong to a customer project. The standard configuration calls this **Budgets 2026** for 2026; your administrator can choose another name.

1. In Explorer, look for the current year's budget project before creating another one.
2. If it does not exist and your administrator has prepared the **Time Budget** category, select the workspace root and choose **New → Time Budget**.
3. Enter **Budgets 2026**, using the year for which you want to book hours.
4. Set **Time Budget** to **Yes**, set **Budget Year** to **2026**, and save.
5. Open that budget project. Use **New → Time Task** to create the required tasks, or review the tasks already there.
6. Set each task's **Time Kind**, **Time Task Key** and, where applicable, **Draws From Balance**, then save.

These are the starting task names used by the existing time setup:

| Task | Time Kind | Time Task Key | Starting balance link |
|---|---|---|---|
| Vacation | Absence | `vacation` | Vacation (statutory) |
| ADV day | Absence | `adv` | ADV |
| Special leave | Absence | `special-leave` | None |
| Sick | Absence | `sick` | None |
| Appointment | Absence | `appointment` | None |
| Public holiday | Absence | `public-holiday` | None |
| Company closure | Absence | `company-closure` | None |
| Training | Internal | `training` | None |
| Internal | Internal | `internal` | None |
| Time for time leave | Absence | `time-in-lieu` | Time for time balance |

Your administrator should review the names, permitted usage and balance rules for your organization. Creating a budget project does not grant anyone a leave balance.

**Check:** the budget project has the correct year, and its tasks distinguish **Absence** from **Internal**. A normal project named “Budgets” with ordinary tasks will still be treated as project work unless the time-budget properties are configured.

## 5. Book working hours and absence

1. Open **Timesheet → My Timesheet**.
2. Select the week you want to record.
3. In an empty row, choose **My First Project**, then **Design**.
4. Enter **1** hour on the appropriate day. Hours save automatically after editing; wait for saving to finish and resolve any error before continuing.
5. For absence, use another empty row, choose the year's **Budgets** project and a task such as **Vacation** or **Sick**. Enter the hours on the appropriate day.
6. For ordinary working hours, a blank **Hour type** means normal hours. Choose another configured type only when applicable. Absence tasks do not use a working-hour type.
7. Leave the week as **Draft** while learning. Submit it only when the entries are correct and you are ready for approval.

Use quarter-hour amounts such as **0.25**, **1.5** or **8**, up to 24 hours per entry. You do not need to submit a week to check that draft hours were saved.

**Check:** the row and day totals update. Reopen or refresh My Timesheet and confirm your draft entries remain.

!!! tip "Project or task is missing"
    Check that the task is inside a Project, both records are active, and you have the required task access. A budget task must match the booking year. Ask your administrator to check task-view permission, assignments and any project-team booking restriction. Creating an approval team is needed for the approval workflow, not for this first draft entry.

## 6. Upload a project-specific drawing

1. Return to **Explorer** and select **My First Project** as the destination folder.
2. Right-click the project folder in the Explorer tree and choose **Add Files...**.
3. Click **Select files** and choose your drawing file, for example **First Project Drawing.pdf**.
4. In the upload queue, select the administrator-configured **Project Drawing** category for the file. Check its name and destination.
5. Click **Upload** and check the per-file result.
6. Find the uploaded drawing in the project and open its preview or details to verify the file.

**Check:** the file is attached directly to an occurrence in this project. A drawing uploaded into Library follows the reusable-definition workflow instead.

!!! tip "Project Drawing is not in the upload list"
    A Library **Drawing** category uses the Definition family and is not offered for direct Explorer uploads. Ask your administrator to create the occurrence category described below. Keep the existing Library Drawing category for reusable drawings.

## Administrator preparation

Review existing configuration before adding records; keep your organization's existing names and rules. Project and drawing categories can be configured in the main MatStream application. The absence steps require the recognized time configuration described below.

### Projects and task planning

- New workspaces receive an editable **Project** category automatically. Its defaults are **Folder** family, **Project** behavior, version creation on every change, and **General** and **Permissions** tabs.
- For an older workspace without it, add a Project category with those family and behavior settings and show it in New.
- The **Task** category must use the **Occurrence** family and **Task** behavior. Add a **Planning** display tab to its configured tabs if you want to assign people and dates from task details.
- Review user access for creating entities, viewing tasks and planning work. Keep deliberate project or task restrictions in place.

### Absence budgets

If the existing time configuration is present, reuse its categories, properties and balances. Before step 4, check for:

| Category | Family | Behavior | Properties needed for this guide |
|---|---|---|---|
| Time Budget | Folder | Project | Time Budget, Budget Year |
| Time Task | Occurrence | Task | Time Kind, Time Task Key, Draws From Balance |

!!! note "Fresh workspace without time configuration"
    The basic workspace seed creates Project and Task categories, but does not create Time Budget, Time Task or the recognized time properties. The current property editor does not expose their internal system-key mappings. Creating ordinary fields with the same names is insufficient. If those time categories and properties are absent, step 4 and the absence booking in step 5 need additional workspace setup; continue with ordinary project hours first. This guide does not add or change a Manage setup template.

For configured workspaces, keep the budget and tasks in active, non-final lifecycle states and enable their categories in New. Keep configuration properties restricted to the appropriate administrators. Balance links are optional for a first absence booking; leave them empty until the matching balance records and rules have been prepared.

See [Time configuration](../admin/time-configuration.md) for hour types, balances and effective dates; [Leave and time balances](../features/time-balances.md) for granting hours; and [Time tracking](../features/time-tracking.md) for approval teams and submission rules.

### Project drawing uploads

In **Configuration → Categories**, create **Project Drawing** with:

- **Family:** Occurrence.
- **File policy:** Allow Direct.
- **Enabled** and **Show in New dialog:** on.
- **General** tab and your chosen lifecycle/version settings.

This category is administrator configuration; it is not included in the basic workspace seed. Its name can be changed to fit your organization. Keep the existing Definition-family Drawing category when you also use drawings from Library.

## What you have created

- One reusable Library item.
- One project with its own item occurrence and tasks.
- A yearly general budget project with absence/internal tasks, when the time configuration is prepared.
- Saved draft hours against the project and an absence task.
- One drawing file belonging directly to the project.

You can use the same sequence for your team's next project.
