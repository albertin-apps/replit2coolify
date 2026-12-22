# 3. GitHub App and repository access

Coolify reads the builder's code from GitHub. The best way to connect them is a
**GitHub App**. One integration gives Coolify:

- access to private repositories,
- a picker for repositories when creating an app,
- **automatic deployments on every push** (via a webhook GitHub sends to Coolify),
- optional preview deployments for pull requests (not needed for this kit).

Official reference: <https://coolify.io/docs/applications/sources/github/app>

## Decide where the builder's repositories live

Pick one of these **before** creating the GitHub App, because it decides where you install
the app.

| Option | How it works | Per-new-app effort | Good for |
|---|---|---|---|
| **1. Shared GitHub organization (recommended)** | Create a free GitHub organization, for example `family-apps`. The builder is an org member and creates/pushes repos there. Install the GitHub App on the org with **All repositories**. | **None.** New repos appear in Coolify automatically. | Builders who will keep making new apps |
| 2. Builder's personal account, all repos | The builder installs the GitHub App on their own account with **All repositories**. | None, but Coolify can read *every* repo they own, including unrelated ones | Builders with no other GitHub use |
| 3. Builder's personal account, selected repos | Install with **Only select repositories** and add each new repo by hand. | The builder (or you, with their login) must tick each new repo in GitHub settings | Tight least-privilege setups |

**Why the organization is recommended:** the builder doesn't have to visit GitHub settings
for each new app. It also keeps their personal account separate from the server, and you
(as an org owner) can help fix things without borrowing their password.

### Setting up the shared organization

1. On GitHub: **Your profile picture → Your organizations → New organization → Free plan.**
   Pick a name, for example `family-apps`.
2. Invite the builder (by GitHub username or email) as a **Member**. Owner rights for the
   builder aren't needed.
3. Under **Organization settings → Member privileges**, make sure members can
   **create repositories** (private ones at least).
4. Tell the builder (and the Replit skill / builder docs) to choose the organization as the
   **owner** when Replit creates the GitHub repository.
   ⚠️ Verify: Replit's GitHub connection must be authorized for the organization. Depending
   on the org's OAuth app policy, an org owner may need to approve Replit's access under
   **Organization settings → Third-party access**.

## Create the GitHub App from Coolify

1. In Coolify, open **Sources → + Add → GitHub App**.
2. Give it a unique name (for example `coolify-family-apps`).
   - If you chose the organization option, enter the **organization name** so the app is
     registered under the org.
   - Leave **System wide** off unless you intend other Coolify teams to use this source.
3. Choose the **automated** installation, select **Register now**, and confirm on GitHub.
   GitHub sends you back to Coolify, which stores the App ID, client credentials, webhook
   secret and private key.
4. Select **Install Repositories on GitHub** and choose the account or organization:
   - **All repositories** for options 1 and 2,
   - **Only select repositories** for option 3.
5. Back in Coolify, the source should list the installation.

The default permissions are read-only on repository contents, metadata and email. Coolify
only needs extra permissions for optional features (pull-request comments, GitHub
Deployments status).

⚠️ Verify: the field names above match the current "automated installation" flow in the
official GitHub App page. If GitHub can't reach Coolify (for example a home server behind
NAT), webhooks won't arrive and auto-deploy won't work. In that case, see the manual
installation path in the same page.

## Granting access to the builder's personal-account repos (options 2 and 3)

Use this if the builder keeps repos under their own GitHub account rather than the shared
organization, or for a repo they created there by mistake. **Only the owner of a GitHub
account can install an app on it**, so the builder has to approve this in their own
GitHub login. You can do it together on a call.

1. **Admin:** in Coolify open **Sources → your GitHub App**. Note the GitHub App's public
   page, `https://github.com/apps/<your-app-name>`. (The **Install Repositories on GitHub**
   button leads to the same place.) Send that link to the builder.
2. **Builder** (signed in to GitHub as themselves): open the link → **Install** (or
   **Configure** if it's already installed) → choose **their own account** →
   pick **All repositories** or **Only select repositories** and tick the app's repo →
   **Install / Save**.
3. **Admin:** back in Coolify, the GitHub App now shows an extra source for the builder's
   account. Coolify adds one source per installation. When adding the app, pick the source
   that matches the repo's owner.
4. **Option 3 only:** each future repo must be added in the builder's
   **GitHub → Settings → Applications → Installed GitHub Apps → <your app> → Configure**,
   or it won't appear in Coolify. This is the recurring chore the shared organization
   avoids.

Alternative for an occasional one-off: **transfer** the repo into the organization
(**repo Settings → Danger Zone → Transfer ownership**). Replit's Git connection may then
need re-pointing to the new URL. ⚠️ Verify in Replit's Git pane after a transfer.

⚠️ Verify: if the GitHub App was registered as private to your account or organization,
GitHub only allows installing it there. To install it on the builder's personal account,
the app must be public ("Any account"), which you can change in the GitHub App's settings on
GitHub. Being public only allows others to *install* it; it doesn't grant access to
anything by itself.

## Changing repository access later

In Coolify: **Sources → your GitHub App → General → Repositories**. This takes you to
GitHub, where you change the selection; then return to Coolify. One GitHub App can also be
installed on several accounts or orgs; Coolify adds a source per installation.

## Test it

1. In Coolify create a **Project** (for example `Family apps`).
2. **+ New → Private Repository (with GitHub App)**, pick a test repo, deploy.
3. Push a small change to that repo on GitHub and confirm Coolify starts a new deployment
   by itself.

Next: [Builder access](04-builder-access.md)
