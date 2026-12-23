# Open MatStream

MatStream runs in your web browser. Sign in with your MatStream account to open your workspace. If you belong to multiple workspaces, you may be asked to choose one.

Open <a href="https://app.matstream.com/" target="_blank" rel="noopener noreferrer" title="Opens in a new tab">app.matstream.com</a> and sign in with your MatStream account.

---

## Email two-factor authentication

Your company administrator configures email two-factor authentication in **MatStream Manage → Settings → Security**. The company is selected in the header; the policy applies to all of its users and workspaces. Set **Email verification interval (days)** to **0** to disable 2FA, or **1–365** to enable it for that many days. When required, enter the six-digit code sent to your account email. This also applies to Google or Microsoft sign-ins and existing sessions whose verification has expired.

Verification belongs to your user account and is stored in the Core database. One successful code verification covers all browsers and devices, MatStream, Manage and your company workspaces. Signing in through another browser does not require another code while your account verification remains valid. If you access companies with different intervals, each company's policy determines whether the account verification is still recent enough. Activity, signing in again and token refresh do not extend the verification period.

Codes expire after **10 minutes**, can be used once, and allow at most **five incorrect attempts**. The compact verification dialog shows the remaining time as a countdown. Reopening it keeps a valid code and its remaining time. A newly issued code restarts the countdown; reloading the screen or a refused resend does not extend an existing code. At zero, request a new code. Wait **one minute** before requesting a replacement. API keys are exempt.

New companies default to **7 days**. Workspaces inherit their company policy. When existing workspace settings are consolidated, the shortest enabled interval is kept; a company whose existing settings were all disabled remains at **0**. Rerunning setup preserves the company policy. The account-verification upgrade carries forward completed verification from active, unexpired sessions using its original verification date. Workspace maintenance tools remain under **Workspaces → select workspace → Maintenance**.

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

---

## Switching between workspaces

If you have access to multiple workspaces, you can switch between them 
by navigating directly to the workspace URL, or by going to the home 
page (`/`) where the workspace picker is shown when no default is set.

To change your default workspace, open the account menu inside the 
workspace you want to switch to and click **Set [workspace name] as default**.

---

## Working in multiple workspaces at the same time

To keep two workspaces open with separate sign-in sessions, use your normal browser window for one workspace and an **Incognito** window for the other.

1. Open the first workspace in your normal browser window.
2. In Chrome, open **New Incognito window** from the browser menu, or press **Ctrl + Shift + N** on Windows.
3. In the Incognito window, open the second workspace's URL and sign in again. You can use the same MatStream account if it has access to both workspaces, or a different account.

**Why is this needed?** Normal tabs and windows in the same browser profile share sign-in data, including cookies and browser storage, for `app.matstream.com`. A second sign-in can replace the session used by the other tabs. Opening another normal tab or window therefore does not give you an independent session.

Incognito keeps its cookies and browser storage separate from your normal window, allowing the two workspace sessions to run alongside each other. Closing all Incognito windows ends that private session, so you will need to sign in again next time.

Additional Incognito windows in the same browser profile share the same private session. For more than two independent workspace sessions, use separate browser profiles or different browsers.

For browser-specific instructions, see [Chrome's Incognito help](https://support.google.com/chrome/answer/95464).

---

## Next steps

- [Workspaces](workspaces.md) — understand what a workspace contains 
  and how users and groups work
- [Quick start](quick-start.md) — start working with entities
- [Your account menu](account-menu.md) — profile, settings, theme and
  default workspace
