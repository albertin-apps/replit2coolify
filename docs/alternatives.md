# Alternatives: ways to run the Replit → GitHub → Coolify workflow

**English** · [Deutsch](de/alternatives.md)

This page compares the ways to get apps from Replit onto a self-hosted Coolify server,
written with a **non-engineer builder** in mind. The kit's recommended setup combines
several of them; they aren't mutually exclusive.

**Recommended combination:**
The Replit Agent prepares the app. The builder creates a private repo in a
dedicated GitHub organization and adds the app in Coolify on a separate
deployment host. Coolify's GitHub App covers **All repositories** in the
organization, so new apps need no per-app admin approval. ChatGPT is an optional coach.

Facts below were checked against official Replit and Coolify docs in December 2026. Both
products change quickly; re-check anything that matters to you.

---

## 1. Replit Agent skill file (recommended core)

**What it is:** a `SKILL.md` instruction file (see [`replit-skill/`](../replit-skill/README.md))
installed in Replit. When the builder asks the Agent to "get this app ready for Coolify",
the Agent follows the skill: makes the app listen on `0.0.0.0` and a configurable port,
lists required environment variables, moves secrets out of code, and so on.

**What Replit actually supports:** Replit Agent has **Skills**, folders containing a
`SKILL.md`, stored in a project's `/.agents/skills` directory, following the open Agent
Skills format. They can be saved to the **workspace** so they're available in every
project, imported from a public GitHub URL, or invoked explicitly by typing `/skill-name`.
Replit also has always-on **Custom Instructions** at workspace level.
Source: <https://docs.replit.com/features/agent/skills>.

| Pros | Cons |
|---|---|
| Works inside the tool the builder already uses; no new app to learn | The Agent is an AI and can still make mistakes; changes should be checked by deploying |
| The same instructions apply to every app, current and future | Agent usage costs Replit credits |
| Can be imported once from a public GitHub URL and saved to the workspace | Skill support and menus may differ by Replit plan; check the builder's plan |
| Code changes stay in the Replit project and are pushed to GitHub normally | The Agent never signs in as the builder. It needs the optional tokens the builder creates in Replit Secrets: a short-lived GitHub token to create and push the private repo, and a team-scoped Coolify token for the [API deploy](builder/04-deploy-on-coolify.md). Without them, those steps stay manual |

**Verdict:** best place for the *code* side of the migration and, with the optional tokens, the recommended way to push and deploy. The builder approves each change and the manual steps remain the fallback.

---

## 2. ChatGPT with the Replit integration, as a coach

**What it is:** the builder talks to ChatGPT, which (through the Replit integration in
ChatGPT) can **create, update and inspect** Replit apps, and can also coach them through
GitHub and Coolify screens. See [`chatgpt/`](../chatgpt/README.md) for paste-in coach
instructions.

**What it can and can't do** (from <https://docs.replit.com/features/platforms/chatgpt>):

- It can create a new Replit App, modify the app in the current conversation, or inspect
  its code without changing it.
- **Each ChatGPT conversation works with one Replit App.** Asking to create a new app in
  the same conversation modifies the existing one; use a separate conversation per app.
- It can't click buttons in GitHub or Coolify for the builder. It can only explain what to
  click.
- **It can't open apps you built directly in Replit**, or apps from other ChatGPT
  conversations (Replit's "Current limitations", checked 2026-12-31). Creating an app
  through it also publishes it on Replit. So it can't help with the builder's existing
  apps: open those in Replit and use the skill there.

| Pros | Cons |
|---|---|
| Friendly, conversational help for someone who isn't technical | Two AIs (ChatGPT and Replit Agent) can contradict each other |
| Good at explaining error messages and screenshots | One-app-per-conversation limit is easy to trip over |
| The builder already has the connection set up | Can confidently give outdated instructions about GitHub/Coolify menus |

**Verdict:** a good *coach* and a fallback for questions. Let the Replit skill do the code
changes. If you use it, set it up alongside
[builder step 1](builder/01-create-github-account.md). Each builder page then shows when
to ask it for help ([builder guide](builder/README.md#your-chatgpt-coach-optional-recommended)).

---

## 3. Coolify auto-deploy with a shared GitHub organization (zero per-app permissions)

**What it is:** the admin installs Coolify's GitHub App on a free GitHub **organization**
dedicated to these apps, with **All repositories**. First the admin and builder complete
the [GitHub setup handoff](admin/00-github-organization.md). New repos under that owner
become available to Coolify without granting access to each one. Each app is still added in
Coolify once, by Replit Agent through the API, by opted-in
[GitHub Actions provisioning](admin/06-api-automation.md), or by hand in the dashboard.
Pushes to the configured branch redeploy it when auto-deploy is enabled.
Details: [admin step 3](admin/03-github-app.md).

| Pros | Cons |
|---|---|
| No GitHub permission screens per new app | One-time setup by the admin |
| Push-to-deploy: the builder's only routine action is "push" (which Replit's Git pane / Agent can do) | The builder must remember to pick the org (not their personal account) as the repo owner |
| The admin can help with repos without borrowing the builder's login | Org OAuth policies may require approving Replit's access once |

**Verdict:** strongly recommended. It removes the most confusing recurring step.

### One repository per app

Builders ask whether creating a repository for every app is necessary. In this kit,
yes: **one private repository per app, created once**, either by Replit Agent with `gh`
([fast path](builder/02-connect-replit-to-github.md#fast-path-let-replit-agent-connect-and-push)) or from Replit's Git pane
([builder step 2](builder/02-connect-replit-to-github.md#3-create-or-connect-the-repository-on-github)).
With the GitHub App on **All repositories**, there's no permission step per new
repository. Coolify's [GitHub App docs](https://coolify.io/docs/applications/sources/github/app)
describe the **All repositories** choice; whether new repositories show up without
refreshing is ⚠️ Verify. Adding the app in Coolify is a separate step, which the Agent's
API path or Actions provisioning can automate.

| Option | Saves | Costs |
|---|---|---|
| One repository per app, created in Replit (recommended) | Nothing extra to learn; Replit's Git pane connects one project to one repository | One short step per new app |
| Admin creates the repository, builder connects it | The builder skips the create form | The builder waits for the admin |
| Admin script, e.g. [`gh repo create example-org/example-app --private`](https://cli.github.com/manual/gh_repo_create) | Consistent names and settings | Someone has to run and maintain it; the builder still connects Replit to it |
| [GitHub template repository](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template) | Starts new apps with the same files | Still one repository per app; existing Replit apps don't fit it |
| Several apps in one repository (monorepo) | Fewer repositories | Coolify needs a different **Base Directory** per app ([Coolify GitHub App](https://coolify.io/docs/applications/sources/github/app)), and Replit projects would have to share one repository. Too fiddly for a non-engineer |

Neither Replit's MCP server nor ChatGPT creates the repository: Replit documents MCP tools for
Replit apps, not for creating GitHub repositories
([Replit MCP](https://docs.replit.com/platforms/mcp-server)). Replit Agent can, using `gh`
in the Shell with the builder's short-lived token.

### Personal repository options

A GitHub organization isn't required for Coolify deployments. If you choose to use the
builder's personal GitHub account, confirm the intended owner and access method before
connecting Replit. Keep private code private.

Use [builder step 1](builder/01-create-github-account.md) to verify and secure
the account, but skip the organization invitation. When
[connecting Replit](builder/02-connect-replit-to-github.md), use the agreed
personal username as **Owner** instead. Keep the same repo, branch, and pre-push checks.

| Access method | What changes |
|---|---|
| GitHub App, **Only select repositories** | The personal account owner approves each private repo. This limits access and supports webhook auto-deploy once the app is configured. |
| GitHub App, **All repositories** | No per-repo approval, but the app can read unrelated repos too. Use only if that broader access is acceptable. |
| Read-only deploy key | The admin can set up per-repo read access without a GitHub App. The key alone doesn't configure push-triggered deploys. |

See [GitHub App and repository access](admin/03-github-app.md) and Coolify's
[deploy key guide](https://coolify.io/docs/applications/sources/deploy-keys).

---

## 4. Alternative: admin adds apps on a single host

**What it is:** the builder only works in Replit and GitHub. When a new repo is ready they
send the admin a message, and the admin adds it on `localhost`, sets the domain and secrets,
and replies with the link. Details: [admin step 4](admin/04-builder-access.md).

| Pros | Cons |
|---|---|
| The builder never needs to learn Coolify | New apps wait for the admin |
| Fewer accounts and permissions to manage | Secrets have to be passed to the admin privately |
| The admin catches misconfigurations early | Doesn't scale if the builder makes apps very frequently |

**Verdict:** choose this only if waiting for the admin on every new app is acceptable.
An invitation doesn't make `localhost` eligible for regular members. For
self-service, choose the [separate-host setup](admin/01-server-and-coolify.md)
before installing.

---

## 5. Coolify API automation

**Recommended for eligible apps:** [Replit Agent calls the API](builder/04-deploy-on-coolify.md)
from the Repl with the builder's token and asks before every change. The
dashboard remains the fallback. **Optional:** the admin can opt repositories
into [GitHub Actions provisioning](admin/06-api-automation.md), taking on
workflow and token maintenance.

ChatGPT coaches rather than calling Coolify. The kit doesn't use custom MCP
connectors; [OpenAI documents full custom MCP support, including writes](https://help.openai.com/en/articles/12584461-developer-mode-and-mcp-apps-in-chatgpt)
for Business and Enterprise/Edu workspaces, not Pro.

---

## 6. Why skipping GitHub isn't recommended

It's tempting to go straight from Replit to the server: download a ZIP, upload files, or
let some tool SSH into the server. For this audience it's a bad trade:

- **This kit's auto-deploy uses GitHub.** Coolify can redeploy when GitHub tells it about
  a push. Without a Git host, this push-to-deploy workflow doesn't apply.
- **GitHub is the backup and history.** If the server dies, the code is safe and Coolify
  can rebuild every app from GitHub. If something breaks, you can go back to an earlier
  version.
- **Replit already has GitHub built in**, and the Replit Agent can commit and push. It's
  the path with the least new tooling.
- **Uploading code by hand to a server** means giving a non-engineer SSH or file-system
  access to the machine that runs everyone's apps. That's riskier and harder to support.
- Coolify can deploy without GitHub (for example a public Git URL, a deploy key, another Git
  host, or a pre-built Docker image), but each of those is *more* technical, not less.

Another Git host (GitLab, Gitea/Forgejo, Bitbucket) works with Coolify too. The
builder docs and skill assume GitHub because Replit's integration and the builder's
guidance target it.

---

## 7. Optional helper tools (decide before using)

Builders asked whether the coach could do more itself. None of these is needed for the
recommended path. Each adds risk, so the admin and builder should decide first.
Two are recommended as optional extras, with step-by-step instructions in
[Optional helpers](builder/optional-helpers.md): `gh` in the Replit Shell with a
least-privilege token, and the cloud browser for Coolify forms under supervision.

| Tool | What it can do | What it can't do, and the risks |
|---|---|---|
| **GitHub app in ChatGPT** ([OpenAI](https://help.openai.com/en/articles/11145903-connecting-github-to-chatgpt)) | Read the repositories you authorize, so the coach can confirm a repository and its files exist. | Read-only. OpenAI points to Codex for editing and pushing. Grant only the repositories needed. |
| **GitHub CLI (`gh`)** | Replit's docs say `gh` can be used in the Replit **Shell** ([Git pane](https://docs.replit.com/features/workspace-tools/git-interface)). | ChatGPT has no shell, so the coach can't run `gh`; the builder types the commands the coach gives. ⚠️ Verify that `gh` is installed in your project. Uses a fine-grained token stored in Replit **Secrets** as `GH_TOKEN`: read-only on one repository for checks; a separate 7-day token only to create a repository. Collaborators can see secret values, so delete the token when done. **Optional, recommended**: [how-to](builder/optional-helpers.md#a-github-cli-gh-in-the-replit-shell). |
| **ChatGPT cloud browser ("do it for me")** ([OpenAI](https://help.openai.com/en/articles/20001280-using-cloud-browser-in-chatgpt)) | Operate websites in its own remote browser on paid plans, for example filling in Coolify forms while you watch, with takeover and confirmation for consequential actions. | Doesn't control your own browser window. Sign-ins persist until they expire. OpenAI warns its prompt-injection safeguards "do not eliminate every risk". Websites may block it. Never let it handle passwords, 2FA, secrets, GitHub permissions or DNS. **Optional, supervised, Coolify forms only**: the builder signs in and confirms each change ([how-to](builder/optional-helpers.md#b-chatgpts-cloud-browser-for-coolify-forms)). |
| **Playwright or Chrome remote debugging** | Lets a program drive a real browser. | Needs a local setup that a non-engineer shouldn't run. A program connected to a signed-in browser can do anything that account can, and saved browser state can be used to impersonate the account ([Playwright](https://playwright.dev/docs/auth)). Not recommended. |
| **Replit MCP server** ([Replit](https://docs.replit.com/platforms/mcp-server)) | In MCP clients such as Codex or Claude Code: find, inspect, update and publish Replit apps you can edit; Replit Agent makes the changes. | Doesn't touch GitHub or Coolify. "Publish" means Replit hosting, not Coolify. The Replit app inside ChatGPT is limited to apps created in that chat ([Replit in ChatGPT](https://docs.replit.com/features/platforms/chatgpt)). Adding a custom MCP server in ChatGPT is documented for Business, Enterprise and Edu ([OpenAI](https://help.openai.com/en/articles/12584461-connecting-custom-mcp-servers-in-chatgpt)); ⚠️ Verify for your plan. |

---

## 8. AI features: Replit-managed AI or your own provider

Apps with AI features built on a paid Replit plan often use **Replit AI
Integrations**: Replit holds the provider credentials and bills usage to Replit
credits ([Replit](https://docs.replit.com/features/integrations/replit-ai-integrations)).
That access doesn't come along to Coolify. Replit's docs don't say how the app
receives those credentials or that they work elsewhere (⚠️ Verify), so the kit
treats them as Replit-only.

| Option | Good for | Trade-offs |
|---|---|---|
| **Direct provider API** (OpenAI, Anthropic, xAI) | Most apps; one provider the builder already knows | Separate API account and billing from chat subscriptions; one key per app with a spending limit |
| **AI gateway** (OpenRouter, Vercel AI Gateway) | Trying or switching models, several providers behind one key | Extra intermediary with its own account, fees and data policies |
| **Keep Replit AI Integrations** | Apps that stay hosted on Replit | Not usable on Coolify |

The [coolify-ready skill](../replit-skill/coolify-ready/SKILL.md) replaces
Replit-managed AI with provider settings read from environment variables,
keeping Replit **Run** working with a key in Replit Secrets. Builder guidance:
[Choosing an AI provider for your app](builder/ai-providers.md).

---

## Quick comparison

| Approach | Who does the work | Builder skill needed | Admin effort | Recommended? |
|---|---|---|---|---|
| Replit Agent skill | Replit Agent | Low (ask the Agent) | None | ✅ Core |
| ChatGPT + Replit integration | Builder, coached | Low | None | ➕ Optional coach |
| GitHub org + auto-deploy | Coolify (automatic) | Very low (push) | One-time | ✅ Yes |
| Builder adds apps on a separate host | Builder | Medium | Initial team, server and source setup | ✅ Recommended |
| Admin adds apps on a single host | Admin | None | Per new app | Alternative |
| Coolify API automation | Script/Action | Very low | High one-time + upkeep | ⚙️ Advanced only |
| Skip GitHub | Builder/admin by hand | High | High | ❌ No |
| Optional helper tools (section 7) | Builder, supervising a tool | Medium to high | Decision and setup | ⚙️ Decide first |
