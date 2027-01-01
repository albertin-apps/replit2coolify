# 3. GitHub App and repository access

[Deutsch](../de/admin/03-github-app.md) · [Admin checklist](README.md)

Coolify reads the builder's code from GitHub. The best way to connect them is a
**GitHub App**. One integration gives Coolify:

- access to private repositories,
- a picker for repositories when creating an app,
- **automatic deployments when enabled**, on pushes to the configured branch
  (via a webhook GitHub sends to Coolify),
- optional preview deployments for pull requests (not needed for this kit).

Official reference: <https://coolify.io/docs/applications/sources/github/app>

## Choose repository access for the GitHub App

Use the repository owner you agreed on in [step 0](00-github-organization.md).
That determines where you install the GitHub App.

| Option | How it works | GitHub App access for each new repo | Good for |
|---|---|---|---|
| **1. Shared GitHub organization (recommended)** | Install the GitHub App on the dedicated organization (for example `family-apps`) with **All repositories**. | **No per-repo approval.** New repos may require refreshing the picker (⚠️ Verify). | Builders who will keep making new apps |
| 2. Builder's personal account, all repos | The builder installs the GitHub App on their own account with **All repositories**. | None, but Coolify can read *every* repo they own, including unrelated ones | Builders with no other GitHub use |
| 3. Builder's personal account, selected repos | Install with **Only select repositories** and add each new repo by hand. | The builder must tick each new repo in their GitHub settings | Tight least-privilege setups |

**Why the organization is recommended:** the builder doesn't have to visit GitHub settings
for each new app. It also keeps their personal account separate from the server, and you
(as an org owner) can help fix things without borrowing their password.

**Visibility isn't deployment.** A visible repository still needs an application
resource created in Coolify and a first deploy (see [step 4](04-builder-access.md)).
After that, a push redeploys the application if it goes to the configured branch,
auto-deploy is enabled, and GitHub's webhook reaches Coolify.

## Create the GitHub App from Coolify

Use the dedicated builder team for self-service, or the default team for
the admin-managed `localhost` alternative. Register the source there; a new
team doesn't inherit another team's GitHub App or SSH credentials.
**⚠️ Verify:** In v4.7.13 a Member needs team-wide **Write** to select a team
GitHub App for a new resource. Updating an existing app with its source
unchanged is different. See [Builder access](04-builder-access.md).

### Fill in the New GitHub App dialog

1. In the Coolify team that will deploy the apps, open **Sources → + Add → GitHub App**
   to open **New GitHub App**.
2. Fill in the fields below. The **Use this App for** checkboxes set up optional
   permissions and webhook events on the next page. Deploying private repositories
   and receiving push events don't require either checkbox.

   | Field | What to choose and why |
   |---|---|
   | **Name** (required) | Enter a recognizable label such as `github-example-org`. This is how you find the source in Coolify. GitHub separately checks that the name is available when you register the app. |
   | **Organization** | For the recommended path, enter the slug from step 0, for example `example-org` from `https://github.com/example-org`, not the display name or full URL. This directs registration to the organization. Sign in to GitHub as an organization owner or GitHub App manager. Leave it empty only to register the app under the personal account signed into GitHub. |
   | **System wide** | Leave unchecked. The current Coolify team can use the source without it. On self-hosted Coolify, checking it makes the source available to every team on the instance; don't use it if other teams should not be able to deploy repositories this installation can read. |
   | **Pull request previews** | Uncheck for this kit, even if it starts checked. Previews build and run a pull request separately from the live app, usually at a test URL. They aren't needed for push-to-deploy. For public repositories or any repository accepting fork contributions, don't allow public previews: untrusted code could run on your server. If you need previews, use **Repository members only** in the application and use separate preview credentials and test data. See [GitHub preview deployments](https://coolify.io/docs/applications/sources/github/preview-deploy). |
   | **GitHub Actions runners** | Leave unchecked. This lets GitHub Actions workflow jobs run on your own build servers; it isn't needed to build or deploy an app through Coolify. It requires an organization, extra permissions and build-server setup. Only enable it for trusted private repositories. See [GitHub Actions runners](https://coolify.io/docs/core/infrastructure/servers/github-actions-runners). |
   | **Self-hosted / Enterprise GitHub** | Leave collapsed and unchanged on GitHub.com, even if Coolify itself is self-hosted. This section is for a separate GitHub Enterprise Server and sets its web and API URLs and Git SSH user and port. Use the [manual installation instructions](https://coolify.io/docs/applications/sources/github/app) for that setup. |

3. Select **Continue**. This creates a source in Coolify; it has no repository
   access yet.

### Register and install the app

1. Under **Automated installation**, choose a **Webhook endpoint** that GitHub
   can reach. Use the instance endpoint for a reachable dashboard, or a custom
   public endpoint when using a tunnel or reverse proxy. Enter only the base URL,
   for example `https://coolify.example.com`, without `/webhooks`. If Coolify says
   **No public endpoint**, fix reachability before continuing. Registering manually
   doesn't make an unreachable webhook work.
2. Review the permissions before selecting **Register with GitHub**. For this
   kit, choose **Do not update pull requests** and leave runners off. Choose
   **Do not create GitHub deployments** if you don't need Coolify to report
   deployment status back to GitHub. This doesn't disable deployments in Coolify.
3. On GitHub, check the account shown on the creation form before submitting.
   For an organization, it should show the exact slug you entered. If it shows a
   personal account instead, stop and check the organization and your GitHub role.
   Confirm an available app name and select **Create GitHub App**. GitHub
   returns you to Coolify, which stores the generated credentials.
4. Back in **Sources**, select **Install repositories** (called
   **Install Repositories on GitHub** in some versions). On GitHub, choose the
   intended organization and review the requested permissions:
   - **All repositories**: Use this for a dedicated organization containing only
     these apps if you want current and future repositories to appear without
     separate approvals. The installation can read unrelated repositories too
     if you later add them to that organization.
   - **Only select repositories**: Choose this for a mixed-use organization or
     tighter access. Select your test or app repositories now and grant access
     separately for each new repository.
   - For a personal-account setup, have the builder approve access as described below.
5. Select **Install** and return to Coolify. Open the source in **Sources** and
   confirm it shows an installation for the expected owner and repository-management
   actions, not a prompt to finish installation. Confirm a granted private
   repository appears in the application picker, then follow [Test it](#test-it) to
   check both cloning and push-triggered redeployment.

⚠️ Verify: labels and defaults vary by Coolify release. Check the
[official setup page](https://coolify.io/docs/applications/sources/github/app) and the
permissions shown on GitHub if your screen differs. Repository access can work
even when GitHub cannot reach the webhook endpoint and auto-deploy fails.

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
   **GitHub → Settings → Applications → Installed GitHub Apps** → `<your app>` → **Configure**,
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
2. **⚠️ Verify:** select **+ New → Git Repository (with GitHub App)** in v4.7.13,
   then pick a test repo and deploy.
3. Confirm **Auto deploy** is enabled. Push a small change to the configured branch
   and confirm Coolify starts a new deployment by itself.

Next: [Builder access](04-builder-access.md)
