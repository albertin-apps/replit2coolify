# Step 2: Connect a Replit app to GitHub

[Deutsch](../de/builder/02-connect-replit-to-github.md) · [← Back to the overview](README.md)

**Time needed:** about 10–15 minutes per app. **You do this:** once per app.
After that, sending changes takes a couple of clicks (see
[step 5](05-updates-and-new-apps.md)).

**Before opening Replit:** finish [step 1](01-create-github-account.md). Have
the agreed **owner** (organization), **repository name** and **branch** at hand.

> **Replit labels last checked:** 2026-12-27, against
> [Replit's Git pane docs](https://docs.replit.com/features/workspace-tools/git-interface).
> Labels marked **⚠️ Verify** aren't in Replit's docs. If your screen differs,
> send your [ChatGPT coach](README.md#your-chatgpt-coach-optional-recommended)
> a screenshot (hide private details) instead of guessing.

<details>
<summary>What this step does, and why</summary>

Replit and GitHub are separate websites. In this step you:

1. let Replit talk to your GitHub account (only needed the first time),
2. create or connect the agreed **private repository** in the admin's GitHub
   organization (its folder in the filing cabinet), and
3. **push** your app's code from Replit into that repository.

You'll do all of it with buttons in Replit's **Git** pane. **You never need to
type commands** in the Shell or Console. If any guide (or the Replit Agent)
suggests typing `git ...` commands, you can ignore that and use the buttons
below instead.

Confirm the intended account, organization membership, exact owner and
branch, and either permission to create the repository or write access to
the repository assigned by the admin. Personal repositories are a separate
[alternative](../alternatives.md).

</details>

---

## 1. Open the Git pane of your project

1. Go to <https://replit.com> and sign in.
2. In the left sidebar, select **Library**, then the **Projects** tab.
3. Click the card with your app's name, for example `recipe-finder`. The
   **Project Editor** opens. Use this exact project name when you talk to the
   coach or the admin.
4. In the Project Editor, select **Tools**, then **Git** under **Setup**.
5. If you see **Initialize Git Repository**, click it. If you see a list of
   changed files and a message box instead, Git is already set up; carry on.

<details>
<summary>What "Initialize Git Repository" means</summary>

It tells Replit to start keeping a version history. Nothing is sent anywhere
yet. The Replit Agent often sets this up automatically, which is why you may
not see the button.

</details>

> **TODO (screenshot):** Replit **Tools** with **Git** under **Setup** highlighted.

## 2. Sign in to GitHub from Replit (first time only)

1. In the Git pane, click the button to connect GitHub, for example
   **Connect to GitHub** *(⚠️ Verify)*.
2. A GitHub window opens. Check that it shows the account from step 1. Sign in
   and complete 2FA if asked. If it's the wrong account, switch before
   authorizing.
3. GitHub asks whether to let **Replit** access your account. Click
   **Authorize** *(⚠️ Verify)*.
   - If GitHub asks **which repositories** Replit may access, prefer **Only
     select repositories** where it works, and add each new app's repository
     as needed. Choose **All repositories** only if the admin agrees.
   - Grant access to the agreed **organization** too. If the admin must
     approve the request, tell them and wait.
4. You're sent back to the Git pane.

**If nothing happens:** your browser may have blocked a pop-up. Allow pop-ups
for `replit.com` (look for an icon in the address bar) and try again.

<details>
<summary>Why this permission matters, and how it differs from Coolify's</summary>

Without this permission Replit can't create repositories or send code to
GitHub on your behalf.

This is the **Replit → GitHub** connection for writing code. The admin
configures a separate **GitHub App for Coolify → GitHub** so Coolify can
read the repository and receive push notifications. Authorizing Replit
doesn't grant Coolify access or add an app in Coolify.

</details>

> **💬 Ask your ChatGPT coach** *(optional)*. When the Git pane or GitHub
> permission screen doesn't match this page, send a screenshot or describe it:
>
> *"I'm on step 2 of the builder guide, connecting my Replit project
> `recipe-finder` to GitHub. The agreed owner is `example-org` and the branch
> is `main`. In Replit's Git pane I see: [describe the buttons or attach a
> screenshot]. What should I click next?"*
>
> The coach can't click in Replit or GitHub for you. Never paste your GitHub
> password, 2FA codes, tokens, or the contents of files that hold secrets.

## 3. Create or connect the repository on GitHub

**If the admin assigned an existing repository:** in the Git pane, choose the
option to connect an existing repository *(⚠️ Verify)* and use its agreed URL,
such as `https://github.com/example-org/recipe-finder`. Don't create a
duplicate. If the Git pane already shows a repository link, check it first;
ask the admin if it points elsewhere.

**If you're creating the repository:**

1. In the Git pane, click the button to create a repository on GitHub, for
   example **Create Repository on GitHub** *(⚠️ Verify)*.
2. Fill in:
   - **Owner:** the exact organization agreed with the admin. If it isn't
     listed, stop and check membership, permission and Replit's
     authorization with the admin. Don't switch to your personal username.
   - **Repository name:** short, lowercase, no spaces, such as
     `recipe-finder`. Using the same name as the Replit project helps.
   - **Description:** optional.
   - **Private:** **choose Private.**
3. Confirm with the create button.

**What you'll see:** the Git pane shows a link to your new repository, such as
`github.com/example-org/recipe-finder`.

<details>
<summary>Does every app need its own repository?</summary>

Yes. Each app gets **one repository**, created **once**, here. Coolify watches
one repository (and branch) per app, and Replit's Git pane connects one
project to one repository. After that, every update is just Commit and Push
([step 5](05-updates-and-new-apps.md)).

You don't need to ask for permissions every time if the admin installed
Coolify's GitHub App for **All repositories** in the organization. Then new
repositories should appear in Coolify without another permission step
(⚠️ Verify with the admin; they may have chosen selected repositories on
purpose). Adding the app in Coolify ([step 4](04-deploy-on-coolify.md)) is
still a separate once-per-app step.

Other options, such as putting several apps in one repository or having the
admin create repositories with a script, exist but make things harder for
you. See [Alternatives](../alternatives.md#one-repository-per-app).

"Remote" is Git's word for "the copy on GitHub". When Replit says *remote*,
read it as *GitHub*.

</details>

## 4. Push your code for the first time

"Push" means **send a copy of your latest code to GitHub**.

1. In the Git pane, review the changed files and select only the files you
   intend to send. Leave out passwords, API keys, `.env` files with secrets
   and private data.
2. In the **message** box, write a short note, for example `First version`.
3. Click **Commit** *(⚠️ Verify)*. Only use **Stage and commit all changes**
   *(⚠️ Verify)* if you reviewed every changed file.
4. **Before clicking Push**, check that the repository link names the agreed
   `owner/repo`, the repository is **Private**, and the branch is the agreed
   one. Replit may say **Push branch as origin/main** *(⚠️ Verify)*; proceed
   only if `main` is the agreed branch. If you can't check the target, stop
   and ask the admin. Then click **Push**.
5. If Replit asks to **pass your GitHub credentials** (for example
   *"Confirm for this session"*), confirm it. It only lets Replit use the
   GitHub sign-in from section 2.

**How to check it worked:** open your repository on GitHub (click the link in
the Git pane). You should see your app's files on the agreed branch, and
**Private** next to the name.

<details>
<summary>What if a secret was already committed?</summary>

Stop and ask for help before pushing. Deselecting a file won't remove it from
the history that would be sent. The admin can help clean it up, and the secret
should be replaced (rotated) at the service that issued it.

A *commit* is a saved snapshot of your code with your note attached.

</details>

> **TODO (screenshot):** Replit Git pane after a successful push, showing the
> repository link.

---

## If it looks different

| What you see | What it means | What to do |
| --- | --- | --- |
| "Repository already exists" | That name already exists under the selected owner. | Confirm with the admin whether to connect it or agree on another name. |
| "Permission denied" / "Authentication failed" | Replit's authorization may be missing or expired, or your account may lack write access. | Repeat section 2 and confirm write access with the admin. |
| Push is rejected because the remote "contains work you do not have" | Someone (or something) changed the code on GitHub directly. | Check the repository and branch, click **Pull** and review the result before pushing again. If you're unsure, ask the admin. |
| No **Git** under **Tools** → **Setup** | Replit has moved or renamed it. | Click **+** in the editor's tab bar, open **Tools & files**, and search for `Git`. Or send the coach a screenshot. |
| The Agent offers to type commands for you | It's trying to help using the Shell. | Ask it to use the Git pane instead, and check the target yourself before pushing. |

More help: [Troubleshooting](troubleshooting.md#github-and-replit).

---

## Done? Check:

- [ ] Your app's files are visible on GitHub.
- [ ] The repository is marked **Private**.
- [ ] You know the full `owner/repo` and target branch (needed in step 4).

Next: [Step 3: Make the app Coolify-ready](03-make-app-coolify-ready.md)

*References: Replit documentation, "Using the Git pane"
(<https://docs.replit.com/features/workspace-tools/git-interface>) and
"Projects" (<https://docs.replit.com/home/projects>).*
