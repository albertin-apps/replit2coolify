# Optional helpers: `gh` in Replit and ChatGPT's cloud browser

[Deutsch](../de/builder/optional-helpers.md) · [← Back to the overview](README.md)

You don't need either of these. The [five steps](README.md#the-steps) work
without them. They can save time once you know the basic path:

| Helper | Use it for | Status |
|---|---|---|
| [A. GitHub CLI (`gh`) in the Replit Shell](#a-github-cli-gh-in-the-replit-shell) | Checking that a repository exists and has your latest push; creating a new repository | Optional, recommended |
| [B. ChatGPT's cloud browser](#b-chatgpts-cloud-browser-for-coolify-forms) | Filling in Coolify forms while you watch | Optional, supervised only |

Agree with your admin before you start. Other tools, such as Replit's MCP
server or browser remote control, are described in
[Alternatives](../alternatives.md#7-optional-helper-tools-decide-before-using)
and aren't recommended for this workflow.

> **Never paste** a token, password, 2FA code or recovery code into ChatGPT,
> the Replit Agent chat, a file, or a screenshot.

---

## A. GitHub CLI (`gh`) in the Replit Shell

`gh` is GitHub's command-line tool. You type a short command in Replit's
**Shell** and it answers questions such as "does this repository exist, and
did my last push arrive?" Your ChatGPT coach can give you the exact command
and read the result with you. ChatGPT can't run it for you; it has no shell.

<details>
<summary>Why a token, and why so careful?</summary>

`gh` needs proof that it may act for you. The safest kind is a
**fine-grained personal access token**: a password-like key that works only
for the organization, repositories and permissions you choose, and that
expires ([GitHub: fine-grained tokens](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens)).

You keep it in Replit's **Secrets** tool, so it never sits in your code.
Replit gives secrets to the project as environment variables, and `gh` reads
a token from the `GH_TOKEN` variable automatically
([Replit: Secrets](https://docs.replit.com/core-concepts/project-editor/app-setup/secrets),
[`gh` environment](https://cli.github.com/manual/gh_help_environment)).

The trade-off: Replit says invited collaborators can see secret values, and
anything running in the project, including your app's code and the Replit
Agent, can read environment variables. Give the token only the permissions
below, a short expiry, and delete it when you no longer need it.

</details>

### A1. Create a read-only token (to check repositories and pushes)

1. On `https://github.com`, select your profile picture (top right) →
   **Settings** → **Developer settings** (bottom of the left sidebar) →
   **Personal access tokens** → **Fine-grained tokens** →
   **Generate new token**.
2. Fill in:

   | Field | Value |
   |---|---|
   | **Token name** | `replit-gh-check` |
   | **Expiration** | 30 days or less |
   | **Resource owner** | Your admin's organization, e.g. `example-org` (not your personal account) |
   | **Repository access** | **Only select repositories** → pick your app's repository, e.g. `example-org/example-app` |
   | **Permissions** → **Repository permissions** | **Contents**: **Read-only**. GitHub adds **Metadata: Read-only** by itself. Leave everything else at **No access**. |

3. Select **Generate token** and copy the token once. You won't see it again.
4. If your organization requires approval, the token shows as **pending**
   until your admin approves it. Until then it can only read public
   repositories ([GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens)).

### A2. Store it in Replit Secrets

1. On `https://replit.com`, open **Library** → **Projects** → your project
   (e.g. `example-app`).
2. Open the **Secrets** tool (lock icon; if you can't see it, use **+** in
   the editor's tab bar → **Tools & files** → search `Secrets`).
3. Select **+ New secret**. **Key:** `GH_TOKEN`. **Value:** paste the token.
   Save.
4. Clear your clipboard by copying any harmless text.

### A3. Check the repository and your latest push

1. Open the **Shell**: **+** in the editor's tab bar → **Tools & files** →
   search `Shell` → **Shell**
   ([Replit Shell](https://docs.replit.com/features/workspace-tools/shell)).
2. Type these commands one at a time, using your own names:

   ```sh
   gh --version
   gh auth status
   gh repo view example-org/example-app --json name,visibility,defaultBranchRef,pushedAt
   gh api repos/example-org/example-app/commits/main --jq '.sha[0:7] + " " + .commit.message'
   git log -1 --oneline
   ```

3. What to look for:
   - `gh --version` prints a version. If it says `command not found`,
     `gh` isn't installed in this project: ⚠️ Verify, or skip this helper.
   - `gh auth status` says you're logged in. It never prints the full token.
   - `visibility` is `PRIVATE`, and the branch is `main` (or the one you agreed).
   - The short code and message from `gh api` match `git log -1`. If they
     match, your latest commit is on GitHub.
4. You can paste the **output** to your coach. Check first that it contains
   no token, password or private data.

### A4. Create a private repository

Use `gh` yourself or let Replit Agent run it in [step 2](02-connect-replit-to-github.md).
It needs a **separate**, more powerful token, so keep it short-lived.

1. Use the dedicated organization where you confirmed private repository
   creation in [step 1](01-create-github-account.md). If the organization
   restricts token access, use GitHub's website instead; `gh` doesn't bypass policy.
2. Create a second fine-grained token as in A1, with these changes:

   | Field | Value |
   |---|---|
   | **Token name** | `replit-gh-create` |
   | **Expiration** | 7 days |
   | **Repository access** | **All repositories** (a new repository doesn't exist yet, so you can't select it) ⚠️ Verify |
   | **Repository permissions** | **Administration**: **Read and write** ([GitHub: permissions for creating repositories](https://docs.github.com/en/rest/authentication/permissions-required-for-fine-grained-personal-access-tokens)) |
   | **For Agent to also push** | **Contents**: **Read and write**. Do not add extra permissions for workflow files; use the manual path if a push needs them. |

3. Put it in **Secrets** as `GH_TOKEN`, replacing the read-only one.
4. Ask Agent as described in step 2, or create only the repo yourself in the **Shell**:

   ```sh
   gh repo create example-org/example-app --private
   ```

   ([`gh repo create`](https://cli.github.com/manual/gh_repo_create)). Then
   connect it in Replit's Git pane as in [step 2](02-connect-replit-to-github.md).
5. **After creation (and any approved push):** delete this token on GitHub (see A5) and put the
   read-only token back if you still need it.

### A5. Revoke the token

Do this when you're finished, when you stop working on the app, or straight
away if you think the token was seen by anyone else.

1. On GitHub: profile picture → **Settings** → **Developer settings** →
   **Personal access tokens** → **Fine-grained tokens** → next to the token,
   select **Delete**, then confirm
   ([GitHub: deleting a token](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#deleting-a-personal-access-token)).
2. In Replit: **Secrets** → `GH_TOKEN` → delete the secret.
3. If the token may have leaked, tell your admin. Organization owners can
   also review and revoke members' tokens
   ([GitHub](https://docs.github.com/en/organizations/managing-programmatic-access-to-your-organization/reviewing-and-revoking-personal-access-tokens-in-your-organization)).

---

## B. ChatGPT's cloud browser (for Coolify forms)

ChatGPT's **cloud browser** runs on a separate computer and can click and type
on websites for you. It pauses for sign-in and for confirmation before
consequential actions, and you can take over at any time
([OpenAI: cloud browser](https://help.openai.com/en/articles/20001280-using-cloud-browser-in-chatgpt)).
It needs a supported paid ChatGPT plan. It doesn't control your own browser
window.

**Use it only for:** filling in the Coolify forms in
[step 4](04-deploy-on-coolify.md), such as the repository, branch, build pack,
port and domain fields, while you watch.

**Never use it for:** passwords, 2FA or recovery codes, secret values or
environment variables with secrets, GitHub permissions or the Coolify GitHub
App, DNS, deleting anything, or anything you don't understand.

### How to use it safely

1. In your coach chat, ask: *"Use the cloud browser to open
   `https://coolify.example.com` and fill in the new-application form for
   `example-org/example-app` on branch `main`. Stop before saving."*
2. When it reaches the Coolify sign-in page, **you** sign in in the secure
   sign-in form, including any 2FA. Never type credentials into the chat.
3. Watch each step. Check the web address before you approve website access.
4. Before anything is saved or deployed, read the values on screen yourself and
   confirm only if they match what you agreed with your admin.
5. If it goes to the wrong site, uses the wrong value, or you feel unsure,
   select **Stop**. Stopping may not undo a completed action, so check
   Coolify before trying again.
6. Enter secret values (passwords, API keys, database URLs) yourself, by
   taking over the browser or in your own browser.
7. When you're done, sign out of Coolify in the cloud browser by clearing its
   cookies for that site: in ChatGPT, **Settings** → **Cloud browser**
   ⚠️ Verify the exact label.

<details>
<summary>Why only supervised, and only Coolify forms?</summary>

- After you sign in, the session stays signed in until it expires, so later
  tasks can use it.
- OpenAI says its protections against prompt injection (instructions hidden
  in a web page) and other risks "do not eliminate every risk". Supervising
  each step limits the damage.
- Coolify forms are low-risk and easy to check on screen. GitHub permissions,
  DNS and secrets are hard to check and costly to undo, so you do those
  yourself or ask the admin.
- Some websites block automated browsers. If that happens, do the step
  yourself.

</details>
