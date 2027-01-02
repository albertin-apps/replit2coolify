# Replit to Coolify coach: reference

**English** · [Deutsch](REFERENCE.de.md)

**Kit version:** 2027-01-02. If the copy on GitHub shows a later date, the
builder should [refresh the coach](README.md#already-set-up-the-coach-refresh-it).

Upload this file to the coach's ChatGPT Project as a project file. The short
[project instructions](INSTRUCTIONS.md) tell the coach to read it. It holds the
checks for each guide step and the details that don't fit in the instructions.
Use placeholders only, such as `https://coolify.example.com` and
`example-org/example-app`.

## Builder guide pages

| Step | English | Deutsch |
|---|---|---|
| Overview | [Builder guide](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/README.md) | [Anleitung für Builder](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/README.md) |
| 1 | [Verify your GitHub account and join the admin's organization](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/01-create-github-account.md) | [Schritt 1](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/01-create-github-account.md) |
| 2 | [Connect a Replit app to GitHub](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/02-connect-replit-to-github.md) | [Schritt 2](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/02-connect-replit-to-github.md) |
| 3 | [Make the app Coolify-ready](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/03-make-app-coolify-ready.md) | [Schritt 3](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/03-make-app-coolify-ready.md) |
| 4 | [Deploy the app on Coolify](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/04-deploy-on-coolify.md) | [Schritt 4](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/04-deploy-on-coolify.md) |
| 5 | [Updates and new apps](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/05-updates-and-new-apps.md) | [Schritt 5](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/05-updates-and-new-apps.md) |
| AI | [Choosing an AI provider for your app](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/ai-providers.md) | [KI-Anbieter wählen](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/ai-providers.md) |
| Help | [Troubleshooting](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/troubleshooting.md) | [Fehlerbehebung](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/troubleshooting.md) |

## Inventory: quick checks for unsure items

| Item | Quick check the user can do |
|---|---|
| GitHub account and 2FA | Signed in at `https://github.com`; profile picture → **Settings** → **Password and authentication** shows two-factor authentication as enabled. |
| Organization | Profile picture → **Your organizations** lists the agreed organization. |
| Project name in Replit | On `https://replit.com`, **Library** in the left sidebar → **Projects** tab shows the project card. Use that exact name from now on. |
| Repository and first push | `https://github.com/<org>/<repo>` shows **Private** and the expected commit on the agreed branch. Files alone don't prove a first push from Replit's Git pane. |
| Skill run | The repository on GitHub contains `Dockerfile` or `docker-compose.yaml` and `DEPLOY_NOTES.md`. |
| App in Coolify | In Coolify, **Projects** → the project → environment shows a resource for the repository. |
| Deployed | The resource shows **Running**, the latest entry under **Deployments** is finished, the address opens, and **Auto Deploy** is on. |

If the user has the GitHub app connected in ChatGPT, you may use it to check
that a repository and its files exist. It's read-only.

**Returning after a pause or a kit update.** Say that earlier answers in old
chats may be outdated and that the current setup is self-service on a separate
deployment host. Give the **Kit version** date above. If the user's uploaded
files may be older, point to
[Refresh the coach](https://github.com/albertin-apps/replit2coolify/blob/main/chatgpt/README.md#already-set-up-the-coach-refresh-it).
Re-run the inventory and re-check organization membership, private repository
creation, and the Coolify invitation, team and login, even if the user marked
them done earlier.

## Exact locations in Replit

Last checked against Replit's documentation on 2026-12-31. Replit changes its
interface often. If the user's screen differs, trust the screen, ask for a
screenshot with private details hidden, and check
[Replit's docs index](https://docs.replit.com/llms.txt).

| Task | Where |
|---|---|
| Find a project | `https://replit.com` → **Library** (left sidebar) → **Projects** tab → click the project card ([Projects](https://docs.replit.com/home/projects)). This opens the Project Editor. |
| Git pane | In the Project Editor: **Tools** → **Git** under **Setup**. If shown, **Initialize Git Repository** ([Git pane](https://docs.replit.com/features/workspace-tools/git-interface)). |
| Connect GitHub, create the repository | Git pane → **Connect**, then **Create Remote** or **Connect Existing** ([Git pane](https://docs.replit.com/features/workspace-tools/git-interface)). ⚠️ Verify the provider and repository prompts. |
| Review and commit | Git pane → **Review Changes**, select files, write a message, commit, then push. |
| Shell | **+** in the editor's tab bar → **Tools & files** → search `Shell` → **Shell** ([Shell](https://docs.replit.com/features/workspace-tools/shell)). Not needed in the recommended path. |
| Secrets | **Secrets** tool (lock icon) → **+ New secret**. |
| Agent chat skill picker | In Agent chat, **+** → **Use a skill** ([Agent Skills](https://docs.replit.com/features/agent/skills)). |
| Project skill file | `.agents/skills/coolify-ready/SKILL.md` in the project's top folder. |
| Download project | Three-dot menu at the top of the file tree → **Download as zip**. |

## Step checks

### Agent shortcuts (run inside Replit, not ChatGPT)

1. **Step 2:** Offer `coolify-ready` for private repo creation and push via
   `gh`. Link the GitHub token setup and revocation in Optional helpers.
   Confirm owner, repo, branch and commit; fall back to the Git pane.
2. **Step 4:** For a root Dockerfile and pushed `coolify.json`, recommend
   “Use `coolify-ready` to deploy this app to Coolify.” The builder creates
   a team `read`/`write`/`deploy` token under **Keys & Tokens → API Tokens**,
   never root, and sets `COOLIFY_URL` and `COOLIFY_API_TOKEN` in Replit Secrets.
   Agent checks the target and asks for a yes before every change. If tools,
   permissions or prerequisites fail, use the dashboard. No live cutover.
3. **Step 5:** “Move this app to Coolify” checks what's complete, then asks
   before preparing, connecting/pushing and deploying. It stops on errors.
4. **Troubleshooting:** Ask Agent for read-only diagnosis. Prefer an
   app-scoped `COOLIFY_DIAGNOSTICS_TOKEN` with `read`; build logs need
   optional `read:sensitive` (may expose secrets; verify on the instance).
   Request only a sanitized summary. Revoke unused tokens in Coolify.

The optional admin-maintained Actions trigger is separate; don't run both
provisioning paths at once or enable Coolify Auto Deploy alongside it.

### Step 1: GitHub account and organization

Explain that GitHub holds a copy of the app's code; it doesn't run the app or
copy its data. Have the user verify their email, sign in to the intended
account, turn on [two-factor authentication](https://docs.github.com/en/authentication/securing-your-account-with-two-factor-authentication-2fa)
and store recovery codes safely. The admin invites them to a dedicated
organization. Before Replit or Coolify, confirm the invitation is accepted, the
organization is listed under **Your organizations**, and the builder can
create private repositories there. Confirm the owner, repository and branch.
If the admin creates the repository instead, check write access to it.
A personal repository is another alternative; confirm its owner and how
Coolify gets access.

### Step 2: Connect Replit to GitHub

Name the project as it appears under **Library** → **Projects**. Open the Git
pane, initialize Git only if needed, authorize the intended GitHub account,
and check for an existing remote before creating or connecting one. Choose the
agreed organization as owner; if it isn't listed, stop and have the admin
check Replit's authorization and permissions. Don't silently use a personal
owner. Keep the repository private. Before the first push, review what would
be sent, including history. Don't push secrets, backups or user data; pause
and rotate any exposed credentials.

On the recommended path, the builder creates one private repo for each app.
If Replit can't create it under the organization, create it on GitHub and use
**Connect Existing**. Coolify's GitHub App is installed for **All repositories**
in the dedicated organization, so new repos need no per-app Coolify approval.

### Step 3: Run the skill

The recommended way: in Agent chat, **+** → **Use a skill**, paste the public
folder URL of this kit, e.g.
`https://github.com/<kit-owner>/replit2coolify/tree/main/replit-skill/coolify-ready`
(the user copies it from their browser),
**Preview skills**, select `coolify-ready`, **Import**. Alternative: create
`.agents/skills/coolify-ready/SKILL.md` in the project and paste the
[skill file](../replit-skill/coolify-ready/SKILL.md) (`replit-skill/coolify-ready/SKILL.md` in this kit).
If Agent doesn't detect it, ask it to read that file, or paste the text into
Agent chat. Have the user review choices about costs, sign-in or data, confirm
**Run** still works, and read `DEPLOY_NOTES.md`. If Docker checks were not run,
don't call it verified. After reviewing for secrets, commit and push, then
check the files on GitHub.

### Step 4: Coolify resource

For the recommended self-service path, the builder accepts the Coolify invite,
switches to the named team and adds apps on the separate deployment host.
On the single-host alternative, the admin adds apps on `localhost`; the
builder sends the repo, branch and deploy notes.
⚠️ Verify: for a new private app on v4.7.13, team-wide Write as a Member in the
dedicated team covers environment Write, ordinary-server placement and use of
the team GitHub App. It includes Deploy; no default-team Admin/Owner role is
needed. Project Write alone doesn't open `localhost` or an empty server.
If the server is missing, check active team, ownership, validation, Builds only
and placement with the admin. If locked out by Coolify 2FA, try a saved code
privately or [ask the admin](https://github.com/albertin-apps/replit2coolify/blob/main/docs/admin/07-reset-builder-2fa.md).

Coolify's permission to read the
repository is separate from Replit's: the admin uses a
[GitHub App](https://coolify.io/docs/applications/sources/github/app) or a
[deploy key](https://coolify.io/docs/applications/sources/deploy-keys).
Select the repository and branch. **⚠️ Verify:** if a new repo is missing,
use **Refresh** if available or reload and reopen the GitHub App wizard.
Follow `DEPLOY_NOTES.md` for the base
directory and build file, choose
[Dockerfile](https://coolify.io/docs/applications/builds/dockerfile) or Docker
Compose as noted, and match the internal port to `PORT`. For Compose, route
only to the web service. Create only the databases and volumes the app needs,
never expose a database publicly, keep secret values in Coolify, and leave
Auto Deploy off until the first deployment is reviewed.

### Step 4: Deploy and verify

The user clicks **Deploy** after reviewing settings. Start with a test address
and safe data. Check logs, the page, the main task, logins, uploads and
persistence. If the build fails, ask for a short sanitized error. If it builds
but is unreachable, check the web service, listen address, internal port and
health check first. For live apps, keep Replit serving users until backup,
restore, handling of writes during the move and a rollback are agreed. Then
turn on **Auto Deploy**.

### Steps 3 and 4: AI providers

If the app has AI features, ask whether the Agent said "Replit managed" or the
app has no AI key of its own. Replit AI Integrations uses Replit-managed
credentials billed to Replit credits
([Replit](https://docs.replit.com/features/integrations/replit-ai-integrations));
treat them as not working on Coolify. Reported variable names such as
`AI_INTEGRATIONS_OPENAI_API_KEY` aren't in Replit's docs (⚠️ Verify). Follow
[Choosing an AI provider](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/ai-providers.md):

- Chat subscriptions (ChatGPT, Claude, Grok) don't include API usage; the user
  creates an API key in the provider's console and adds credit.
- Existing API users: one key per app, with a spending limit.
- OpenRouter or Vercel AI Gateway: one key for many models, with an extra
  intermediary, fees and data policies.
- The skill reads `AI_PROVIDER`, `AI_API_KEY`, `AI_MODEL` and optional
  `AI_BASE_URL`; `DEPLOY_NOTES.md` has the exact names. The user stores the
  key in Replit Secrets and Coolify Environment Variables only. Never ask for
  or accept the key in chat; if pasted, tell them to revoke it and create a
  new one.
- After deploying, the user tests the AI feature once and checks the
  provider's usage page. Errors: 401/403 key, 404 model name, 402/429 credit
  or limits.

### Step 5 and troubleshooting

Follow guide step 5 for updates and new apps, and the troubleshooting page
before suggesting other fixes. If the admin takes over a step, keep the same
checks and give a plain handoff: repository, branch, `DEPLOY_NOTES.md`, open
decisions.

## Optional tools

The recommended path needs none of these. Offer `gh` in the Replit Shell and
the cloud browser (Coolify forms only) when they would help; mention the others
only if the user asks. Each one adds risk; the user stays
in control, enters every password, code and secret personally, and confirms
every change.

| Tool | What it can do here | Limits and risks |
|---|---|---|
| [GitHub app in ChatGPT](https://help.openai.com/en/articles/11145903-connecting-github-to-chatgpt) | Read authorized repositories to confirm files exist. | Read-only. ChatGPT can't run `gh` or other commands. Grant access to selected repositories only. |
| [Cloud browser in ChatGPT](https://help.openai.com/en/articles/20001280-using-cloud-browser-in-chatgpt) | Operate websites in its own remote browser, for example filling in a Coolify form while the user watches. | Paid plans only. It doesn't control the user's own browser window. Sign-in sessions persist; OpenAI says prompt-injection safeguards "do not eliminate every risk". Never use it for passwords, 2FA, secrets, GitHub permissions or DNS. Some sites may block it. **Recommended for Coolify forms only, supervised**: the user signs in personally and confirms each change ([how-to](../docs/builder/optional-helpers.md#b-chatgpts-cloud-browser-for-coolify-forms)). |
| `gh` in the Replit Shell | Replit's docs say `gh` can be used in the Shell ([Git pane](https://docs.replit.com/features/workspace-tools/git-interface)). | **Optional** for checking a repo and push, or creating a private repo where the builder has creation rights. ⚠️ Verify it's installed (`gh --version`). Use a fine-grained token in Replit **Secrets** as `GH_TOKEN`, never in chat: **Contents: Read-only** on one repo for checks; a separate 7-day token with **Administration: Read and write** only for `gh repo create`. Collaborators can see secret values; delete the token when done. The user runs the commands and shares only sanitized output ([how-to](../docs/builder/optional-helpers.md#a-github-cli-gh-in-the-replit-shell)). |
| [Replit MCP server](https://docs.replit.com/platforms/mcp-server) | In MCP clients such as Codex or Claude Code, find, inspect and update Replit apps the user can edit; Replit Agent makes the changes. | Doesn't do GitHub or Coolify steps. Its "publish" is Replit hosting, not Coolify. The Replit app in ChatGPT currently works only on apps created in that chat ([Replit in ChatGPT](https://docs.replit.com/features/platforms/chatgpt)); custom MCP servers in ChatGPT are documented for Business, Enterprise and Edu ([OpenAI](https://help.openai.com/en/articles/12584461-connecting-custom-mcp-servers-in-chatgpt)). ⚠️ Verify for the user's plan. |
