# Step 2: Connect a Replit app to GitHub

**Time needed:** about 10–15 minutes per app. **You do this:** once per app.
After that, sending changes takes a couple of clicks (see
[step 5](05-updates-and-new-apps.md)).

[← Back to the overview](README.md)

---

## What this step does, and why

Replit and GitHub are separate websites. In this step you:

1. let Replit talk to your GitHub account (only needed the first time),
2. create a **private repository** on GitHub for this app (its folder in the
   filing cabinet), and
3. **push** your app's code from Replit into that repository.

You'll do all of it with buttons in Replit's **Git** tool. **You never need to
type commands** in the Shell or Console. If any guide (or the Replit Agent)
suggests typing `git ...` commands, you can ignore that and use the buttons
below instead.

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
2. A GitHub window opens. Log in if asked (including the 6-digit code from your
   phone).
3. GitHub asks whether to let **Replit** access your account. Click
   **Authorize** *(label may differ)*.
   - If GitHub asks **which repositories** Replit may access, choosing **All
     repositories** is simplest, so new apps work without coming back here.
     If you prefer, choose **Only select repositories**, but then you'll need to
     revisit this setting for every new app.
   - If you're part of the admin's **organization** and want your apps to live
     there, grant access to that organization too. An organization may need
     the admin to approve the request; if so, tell them.
4. You're sent back to Replit.

**Why it matters:** without this permission Replit can't create repositories
or send code to GitHub on your behalf.

**If nothing happens:** your browser may have blocked a pop-up window. Look for
a small "pop-up blocked" icon in the address bar, allow pop-ups for
`replit.com`, and try again.

## 3. Create the repository on GitHub

1. In the Git tool, look for a button such as **Create Remote**, **Create
   repository on GitHub** or **Connect to GitHub** *(label may differ)*.
2. Fill in:
   - **Owner**: your own username, or the admin's organization if you were
     invited and agreed to use it.
   - **Repository name**: a short name with no spaces, such as
     `recipe-finder`. Use lowercase letters, numbers and dashes.
   - **Description**: optional.
   - **Private**: **tick this / choose Private.** This keeps the code hidden
     from the public. Coolify can still reach it with the permission the admin
     sets up.
3. Click **Create Repository on GitHub** *(label may differ)*.

**What you'll see:** the Git tool now shows a link to your new repository
(something like `github.com/your-username/recipe-finder`).

> **Note:** the "remote" is Git's word for "the copy on GitHub". When Replit
> says *remote*, read it as *GitHub*.

## 4. Push your code for the first time

"Push" means **send a copy of your latest code to GitHub**.

1. In the Git tool, the list of files is your **changes**. Make sure they're
   all selected (there's usually a box to select everything, or they're
   selected automatically).
2. In the **message** box, write a short note about this version, for example
   `First version`.
3. Click **Commit** (or **Stage and commit all changes**) *(label may differ)*.
   A *commit* is a saved snapshot with your note attached.
4. Click **Push** *(label may differ)*. Replit may say something like **Push
   branch as origin/main**. That's correct; *main* is the name of the main line
   of your app's history.
5. If Replit shows a dialog asking to **pass your GitHub credentials** (for
   example *"Confirm for this session"*), confirm it. It only lets Replit use
   the GitHub sign-in from step 2.

**How to check it worked:** open your repository on GitHub (click the link in
the Git tool, or go to <https://github.com> → your profile picture → **Your
repositories**). You should see your app's files, and a little padlock or the
word **Private** next to the name.

> **TODO (screenshot):** Replit Git tool after a successful push, showing the
> repository link.

---

## If it looks different

| What you see | What it means | What to do |
| --- | --- | --- |
| "Repository already exists" | A repository with that name is already in your GitHub account. | Choose a different name, or ask the admin whether to reuse the existing one. |
| "Permission denied" / "Authentication failed" | Replit's permission to use GitHub is missing or expired. | Repeat section 2 (sign in to GitHub from Replit). |
| Push is rejected because the remote "contains work you do not have" | Someone (or something) changed the code on GitHub directly. | Click **Pull** first, then **Push** again. If that fails, ask the admin. |
| No Git tool in the Tools list | Replit has moved or renamed it. | Search the Tools list for "Git" or "Version control", or ask the Replit Agent where it is. |
| The Agent offers to type commands for you | It's trying to help using the Shell. | You can let it, but the buttons are easier to follow. Ask it to use the Git tool instead. |

More help: [Troubleshooting](troubleshooting.md#github-and-replit).

---

## Done? Check:

- [ ] Your app's files are visible on GitHub.
- [ ] The repository is marked **Private**.
- [ ] You know the repository's name (you or the admin need it in step 4).

Next: [Step 3: Make the app Coolify-ready](03-make-app-coolify-ready.md)

*Reference: Replit documentation, "Using the Git pane"
(<https://docs.replit.com/features/workspace-tools/git-interface>).*
