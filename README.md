# replit2coolify

A kit for moving apps built on **Replit** to a self-hosted **Coolify** server, and for
continuing to build new ones the same way. It's written for **someone who isn't a software
engineer** working with an admin who runs the server.

Coolify is an open-source, self-hostable alternative to platforms like Heroku/Netlify/Vercel.
It turns a GitHub repository into a running website with HTTPS.

## Who this is for

| You are… | You'll… | Start here |
|---|---|---|
| **The builder**: you make apps on Replit (no coding background needed) | create a GitHub account, connect Replit to GitHub, let the Replit Agent make each app "Coolify-ready", and push changes | [Builder guide](docs/builder/README.md) |
| **The admin**: you run the Coolify server | install Coolify, set up domains and HTTPS, connect Coolify to GitHub, and decide how new apps get added | [Admin guide](docs/admin/README.md) |

## How it works

```mermaid
flowchart LR
    R["Replit<br/>(build the app)"] -->|push code| G["GitHub<br/>(stores the code)"]
    G -->|"automatic on every push"| C["Coolify<br/>(your server)"]
    C --> W["Live website<br/>myapp.apps.example.com"]
```

1. **Replit:** the builder builds the app as usual. A Replit Agent **skill** adjusts it
   so it runs outside Replit (port, environment variables, no hard-coded secrets).
2. **GitHub:** the app's code is pushed to a GitHub repository. This is the backup, the
   history, and what Coolify watches.
3. **Coolify:** the app is added once in Coolify. After that, **every push to GitHub
   redeploys it automatically**.

## What's in the kit

| Part | What it is |
|---|---|
| [`docs/builder/`](docs/builder/README.md) | Step-by-step beginner guide: GitHub account, Replit → GitHub, using the skill, deploying in Coolify, troubleshooting, glossary |
| [`replit-skill/`](replit-skill/README.md) | A Replit Agent skill that makes an app Coolify-ready |
| [`chatgpt/`](chatgpt/README.md) | Paste-in instructions to use ChatGPT (with its Replit integration) as a patient coach |
| [`docs/admin/`](docs/admin/README.md) | One-time Coolify setup for the server owner, plus optional API automation |
| [`docs/alternatives.md`](docs/alternatives.md) | Other ways to do this, with honest pros and cons |

## Quickstart

1. **Admin:** follow the [admin guide](docs/admin/README.md) (server, domain, GitHub App).
   Recommended: a shared GitHub organization so new repos show up in Coolify automatically.
2. **Builder:** follow the [builder guide](docs/builder/README.md) to create a GitHub
   account and connect Replit.
3. **Builder:** install the [Replit skill](replit-skill/README.md) and ask the Agent to
   prepare an app, then push it to GitHub.
4. **Admin or builder:** add the repo in Coolify and deploy. Pushes after that redeploy
   on their own.
5. Stuck? Use the [ChatGPT coach](chatgpt/README.md) or the builder guide's
   troubleshooting section.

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

TODO: no license chosen yet. Until one is added, default copyright applies.
The maintainer should pick one (for example MIT or CC BY 4.0 for docs) before inviting
contributions.
