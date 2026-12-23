# Step 2: Connect a Replit app to GitHub

[Deutsch](../de/builder/02-connect-replit-to-github.md) · [← Back to the overview](README.md)

**Time needed:** about 10–15 minutes per app. **You do this:** once per app.
After that, sending changes takes a couple of clicks (see
[step 5](05-updates-and-new-apps.md)).

---

## What this step does, and why

Replit and GitHub are separate websites. In this step you:

1. let Replit talk to your GitHub account (only needed the first time),
2. create or connect the agreed **private repository** in the admin's GitHub
   organization (its folder in the filing cabinet), and
3. **push** your app's code from Replit into that repository.

You'll do all of it with buttons in Replit's **Git** tool. **You never need to
type commands** in the Shell or Console. If any guide (or the Replit Agent)
suggests typing `git ...` commands, you can ignore that and use the buttons
below instead.

**Before opening Replit:** finish [step 1](01-create-github-account.md).
Confirm the intended account, organization membership, exact owner and
branch, and either permission to create the repository or write access to
the repository assigned by the admin. Personal repositories are a separate
[alternative](../alternatives.md).

> **About button names.** Replit updates its interface often. The labels below
> come from Replit's documentation and recent tutorials, but they may have
> changed slightly. Look for the closest match. If you're stuck, ask the
> Replit Agent: *"Where is the Git tool, and how do I connect this project to
> GitHub?"*

---

## 1. Open the Git tool

1. Open your app (your **Repl**) in Replit.
2. Find the **Tools** area. It's usually on the left side, or reached with a
   **+** button that opens a new tab *(location may differ)*.
3. Choose **Git**. You can also use the search box in the Tools list and type
   "Git".

**What you'll see:**

- If the app has never used Git, there may be a button called **Initialize
  Repository** *(label may differ)*. Click it. This just tells Replit to start
  keeping a version history; nothing is sent anywhere yet.
- If the app already has a history (the Replit Agent often sets this up
  automatically), you'll see a list of files and a box for a message instead.
  That's fine. Carry on.

> **TODO (screenshot):** Replit Tools list with "Git" highlighted.

## 2. Sign in to GitHub from Replit (first time only)

1. In the Git tool, click **Connect to GitHub** or **Sign in with GitHub**
   *(label may differ)*.
2. A GitHub window opens. Verify it shows the account you checked in step 1.
   Log in and complete 2FA if asked. If it's the wrong account, switch before
   authorizing.
3. GitHub asks whether to let **Replit** access your account. Click
   **Authorize** *(label may differ)*.
   - If GitHub asks **which repositories** Replit may access, prefer **Only
     select repositories** where it works; add each new app's repository as
     needed. Choose **All repositories** only if the admin agrees to the
     broader access.
   - Grant access to the agreed **organization** too. An organization may
     need the admin to approve the request; if so, tell them and wait for
     approval.
4. You're sent back to Replit.

**Why it matters:** without this permission Replit can't create repositories
or send code to GitHub on your behalf.

This is the **Replit → GitHub** connection for writing code. The admin
configures a separate **GitHub App for Coolify → GitHub** so Coolify can
read the repository and receive push notifications. Authorizing Replit
doesn't grant Coolify access or add an app in Coolify.

**If nothing happens:** your browser may have blocked a pop-up window. Look for
a small "pop-up blocked" icon in the address bar, allow pop-ups for
`replit.com`, and try again.

> **💬 Ask your ChatGPT coach** *(optional)*. When the Git tool or GitHub
> permission screen doesn't match this page, describe what you see:
>
> *"I'm on step 2 of the builder guide, connecting my Replit app to GitHub.
> The agreed owner is `example-org` and the branch is `main`. In Replit's Git
> tool I see: [describe the buttons]. What should I click next?"*
>
> The coach can't click in Replit or GitHub for you. Never paste your GitHub
> password, 2FA codes, tokens, or the contents of files that hold secrets.

## 3. Create or connect the repository on GitHub

If the admin assigned an existing repository, use the Git tool's option to
connect an existing remote *(label may differ)* and use its agreed GitHub
URL. Don't create a duplicate. If Replit already shows a remote, verify it
before doing anything else; ask the admin if it points elsewhere or if the
assigned repository already has changes you're unsure how to incorporate.

If you're creating the repository:

1. In the Git tool, look for a button such as **Create Remote**, **Create
   repository on GitHub** or **Connect to GitHub** *(label may differ)*.
2. Fill in:
   - **Owner**: the exact organization agreed with the admin. If it isn't
     listed, stop and check membership, permission and Replit authorization
     with the admin. Don't switch to your personal username.
   - **Repository name**: a short name with no spaces, such as
     `recipe-finder`. Use lowercase letters, numbers and dashes.
   - **Description**: optional.
   - **Private**: **tick this / choose Private.** This keeps the code hidden
     from the public. Coolify can still reach it with the permission the admin
     sets up.
3. Click **Create Repository on GitHub** *(label may differ)*.

**What you'll see:** the Git tool now shows a link to your new repository
(something like `github.com/your-org/recipe-finder`).

> **Note:** the "remote" is Git's word for "the copy on GitHub". When Replit
> says *remote*, read it as *GitHub*.

## 4. Push your code for the first time

"Push" means **send a copy of your latest code to GitHub**.

1. In the Git tool, review the **changes** and select only the files you
   intend to send. Don't include passwords, API keys, `.env` files with
   secrets, or private data. If a secret is already in a commit, stop and
   ask for help before pushing; deselecting a file won't remove it from history.
2. In the **message** box, write a short note about this version, for example
   `First version`.
3. Click **Commit** *(label may differ)*. Only use **Stage and commit all
   changes** if you reviewed every changed file and intend to send all of
   them. A *commit* is a saved snapshot with your note attached.
4. **Before clicking Push**, check that the remote URL names the agreed
   `owner/repo`, the repository is **Private**, and the destination branch
   matches what you agreed with the admin. Replit may say **Push branch as
   origin/main**; proceed only if `origin` is that repository and `main`
   is the agreed branch. If you can't verify the target, stop and ask the
   admin. Then click **Push** *(label may differ)*.
5. If Replit shows a dialog asking to **pass your GitHub credentials** (for
   example *"Confirm for this session"*), confirm it. It only lets Replit use
   the GitHub sign-in from step 2.

**How to check it worked:** open your repository on GitHub (click the link in
the Git tool, or open the agreed repository URL on <https://github.com>).
You should see your app's files on the agreed branch, and a little padlock
or the word **Private** next to the name.

> **TODO (screenshot):** Replit Git tool after a successful push, showing the
> repository link.

---

## If it looks different

| What you see | What it means | What to do |
| --- | --- | --- |
| "Repository already exists" | That name already exists under the selected owner. | Confirm with the admin whether to connect it or agree on another name. |
| "Permission denied" / "Authentication failed" | Replit's authorization may be missing or expired, or your account may lack write access. | Repeat section 2 and confirm write access with the admin. |
| Push is rejected because the remote "contains work you do not have" | Someone (or something) changed the code on GitHub directly. | Verify the remote and branch, click **Pull** and review the result before pushing again. If you're unsure, ask the admin. |
| No Git tool in the Tools list | Replit has moved or renamed it. | Search the Tools list for "Git" or "Version control", or ask the Replit Agent where it is. |
| The Agent offers to type commands for you | It's trying to help using the Shell. | Ask it to use the Git tool instead, and check the target yourself before pushing. |

More help: [Troubleshooting](troubleshooting.md#github-and-replit).

---

## Done? Check:

- [ ] Your app's files are visible on GitHub.
- [ ] The repository is marked **Private**.
- [ ] You know the full `owner/repo` and target branch (needed in step 4).

Next: [Step 3: Make the app Coolify-ready](03-make-app-coolify-ready.md)

*Reference: Replit documentation, "Using the Git pane"
(<https://docs.replit.com/features/workspace-tools/git-interface>).*
