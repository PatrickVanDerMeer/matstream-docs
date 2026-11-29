# Open MatStream

MatStream runs in your web browser. Sign in with your MatStream account to open your workspace. If you belong to multiple workspaces, you may be asked to choose one.

Open <a href="https://app.matstream.com/" target="_blank" rel="noopener noreferrer" title="Opens in a new tab">app.matstream.com</a> and sign in with your MatStream account.

---

## After sign-in

When you sign in, MatStream checks your workspace access and redirects 
you automatically based on the following rules:

| Situation | Behaviour |
|---|---|
| **Default workspace set** | Automatic redirect after a 5-second countdown. Click **Continue** to go immediately. |
| **One workspace, no default** | Immediate redirect to that workspace. |
| **Multiple workspaces, no default** | A workspace picker is shown — select which workspace to open. |
| **No workspace access yet** | Ask your workspace administrator to invite you, then sign in again. |

---

## Setting a default workspace

When you are inside a workspace, open the **account menu** (top right, 
your email address) and click **Set [workspace name] as default**.

MatStream remembers this workspace and redirects you to it 
automatically on every subsequent sign-in.

!!! tip
    If you belong to multiple workspaces and want to switch your 
    default, open the account menu in the workspace you want to 
    set as default and click **Set [workspace name] as default**.

---

## Workspace URL

Each workspace has a unique URL based on its slug, for example:

```
https://app.matstream.com/w/my-company
```

In this example, **`my-company` is the workspace slug**. It is the part immediately after `/w/` and identifies which workspace to open.

- `https://app.matstream.com` is the MatStream app address.
- `/w/` indicates that the address opens a workspace.
- `my-company` is the slug for that workspace.

Your workspace will have its own slug. Copy the full workspace URL from your browser when bookmarking or sharing it.

You can bookmark this URL or share it with colleagues who are already 
members of the workspace.

!!! warning
    Navigating to a workspace URL you are not a member of will show 
    an **Access Denied** page. Contact the workspace administrator 
    to request access.

---

## Switching between workspaces

If you have access to multiple workspaces, you can switch between them 
by navigating directly to the workspace URL, or by going to the home 
page (`/`) where the workspace picker is shown when no default is set.

To change your default workspace, open the account menu inside the 
workspace you want to switch to and click **Set [workspace name] as default**.

---

## Next steps

- [Workspaces](workspaces.md) — understand what a workspace contains 
  and how users and groups work
- [Quick start](quick-start.md) — start working with entities
- [Your account menu](account-menu.md) — profile, settings, theme and
  default workspace
