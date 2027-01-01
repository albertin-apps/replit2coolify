# replit2coolify

**English** · [Deutsch](README.de.md)

A kit for moving apps built on **Replit** to a self-hosted **Coolify** server, and for
continuing to build new ones the same way. It's written for **someone who isn't a software
engineer** working with an admin who runs the server.

Coolify is an open-source, self-hostable alternative to platforms like Heroku/Netlify/Vercel.
It turns a GitHub repository into a running website with HTTPS.

## Start here: get GitHub ready first

The recommended workflow is **builder self-service**: the admin sets up Coolify
on a management host and registers a separate deployment host. The builder can
then create private repositories and deploy new apps without per-app admin
approval. A [single-host, admin-managed setup](docs/admin/01-server-and-coolify.md#choose-before-buying-or-installing)
is an alternative if the builder only needs to push updates.

Complete this GitHub handoff before setting up Replit or Coolify:

1. **Builder:** [create or verify your personal GitHub account](docs/builder/01-create-github-account.md),
   secure it with two-factor authentication, and send the admin your GitHub username.
   Optional, recommended: [set up the ChatGPT coach](chatgpt/README.md) at the same time,
   so it can guide you through this and every later builder step.
2. **Admin:** [create or reuse a dedicated GitHub organization](docs/admin/00-github-organization.md)
   and invite the builder as a member. Enable private repository creation for
   members. When connecting Coolify, install its GitHub App for **All repositories**
   in this dedicated organization.
3. **Together:** the builder accepts the invitation and checks that the organization
   appears under **Your organizations**. Confirm the organization is available
   as **Owner** when the builder creates a private repository. If repository
   creation is admin-managed instead, confirm write access to the assigned repo.

An organization is a prerequisite for **this recommended path**, not for deployment in
general. If you choose a personal repository, agree on its owner and how Coolify will
get access before proceeding. See [personal-repository alternatives](docs/alternatives.md#personal-repository-options).

## Who this is for

| You are… | You'll… | Start here |
|---|---|---|
| **The builder**: you make apps on Replit (no coding background needed) | create private repositories, let the Replit Agent prepare each app, deploy it in Coolify, and push updates | [Builder guide](docs/builder/README.md) |
| **The admin**: you run the Coolify server | set up the GitHub organization and access, install Coolify, configure domains and HTTPS, and connect Coolify to GitHub | [Admin guide](docs/admin/README.md) |

## How it works

```mermaid
flowchart LR
    R["Replit<br/>(build the app)"] -->|push code| G["GitHub<br/>(stores the code)"]
    G -->|"push triggers deploy when enabled"| C["Coolify<br/>(your server)"]
    C --> W["Live website<br/>myapp.apps.example.com"]
```

1. **Replit:** the builder builds the app as usual. A Replit Agent **skill** adjusts it
   so it runs outside Replit (port, environment variables, no hard-coded secrets).
2. **GitHub:** the private repository holds the code and its history, not app data.
3. **Coolify:** the builder adds the app and verifies the first deployment.
   After that, pushes to the configured branch redeploy it when auto-deploy is enabled.

## What's in the kit

| Part | What it is |
|---|---|
| [`docs/builder/`](docs/builder/README.md) | Step-by-step beginner guide: GitHub account, Replit → GitHub, using the skill, choosing an AI provider, deploying in Coolify, troubleshooting, glossary |
| [`replit-skill/`](replit-skill/README.md) | A Replit Agent skill that makes an app Coolify-ready |
| [`chatgpt/`](chatgpt/README.md) | Short paste-in instructions plus a reference file that turn a ChatGPT Project into a patient coach that follows the builder guide step by step and skips steps you've done |
| [`docs/admin/`](docs/admin/README.md) | One-time Coolify setup for the server owner, plus optional API automation |
| [`docs/alternatives.md`](docs/alternatives.md) | Other ways to do this, with honest pros and cons |

## Quickstart

1. **Builder and admin:** finish the [GitHub handoff](#start-here-get-github-ready-first) above.
2. **Admin:** follow the rest of the [admin guide](docs/admin/README.md) to set up
   Coolify. Before buying or installing, [choose a host setup](docs/admin/01-server-and-coolify.md#choose-before-buying-or-installing):
   separate hosts for self-service, or one host for admin-managed apps. Set up
   DNS, configure the GitHub App source in the team that will deploy, and test
   repository access.
3. **Builder:** [connect Replit to the agreed GitHub owner](docs/builder/02-connect-replit-to-github.md),
   install the [Replit skill](replit-skill/README.md), and ask the Agent to
   prepare an app, then push it to GitHub.
4. **Builder (or admin on one host):** add the app in Coolify, verify the first
   deployment, then push a change to test auto-deploy.
5. Stuck? Ask your [ChatGPT coach](chatgpt/README.md) (set up alongside the builder's
   GitHub step) or use the builder guide's troubleshooting section.

Not sure this is the right approach? Read [alternatives](docs/alternatives.md).

## Placeholders, not real hosts

All examples use `coolify.example.com` (dashboard) and `*.apps.example.com` (apps).
Substitute your own domain. If you fork this repo publicly, don't commit your real
hostnames, server IPs or API tokens.

## Credits and disclaimer

The overall workflow (Replit → GitHub → Coolify) was inspired by the article
[How to Deploy Replit Projects on Vultr using Coolify](https://docs.vultr.com/how-to-deploy-replit-projects-on-vultr-using-coolify).
**This project isn't affiliated with, endorsed by or sponsored by Vultr**, and it doesn't
require Vultr. Any server that can run Coolify works: any VPS provider or a home server.

This project also isn't affiliated with Replit, Coolify (coollabs), GitHub or OpenAI.
Product features and menus change; each guide notes when facts were last checked and
links to the official documentation.

## License

This project is licensed under the GNU General Public License v3.0 only (GPL-3.0-only).
See [`LICENSE`](LICENSE).

## Maintaining both languages

English is authoritative. Follow the [translation maintenance rule](docs/translations.md)
when revising the guides.
