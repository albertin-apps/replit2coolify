# Glossary

[Deutsch](../de/builder/glossary.md) · [← Back to the overview](README.md)

Plain-language meanings of the technical words in this guide, in alphabetical
order.

---

### Admin

The person who owns the GitHub organization, runs the Coolify server, does
the one-time technical setup and helps with anything server-related.

### Agent (Replit Agent)

Replit's built-in AI assistant. You describe what you want in plain words and
it writes or changes the app's code.

### AI gateway

A service that forwards your app's AI requests to many models from different
companies with one key, for example OpenRouter or Vercel AI Gateway. It adds
another company, with its own fees and data rules, between your app and the
model. See [Choosing an AI provider for your app](ai-providers.md).

### API key

A secret password that lets your app use another company's service (for
example an AI or payments service). Treat it like a bank PIN: never put it in
code or share it publicly. For AI, create one key per app in the provider's
console; a ChatGPT, Claude or Grok chat subscription doesn't include one. See
[Choosing an AI provider for your app](ai-providers.md).

### Auto deploy

A Coolify setting: when new code arrives on the configured GitHub branch,
Coolify rebuilds and restarts the existing app by itself.

### Branch

A separate line of history for the code. You'll normally only use one, called
**`main`**.

### Build

Turning the app's code into something ready to run. Coolify does this every
time you deploy.

### Build pack

How Coolify should build the app. In this guide, usually **Dockerfile** (one
recipe file) or **Docker Compose** (several parts working together). Coolify's
default, **Nixpacks**, tries to guess automatically; we don't rely on it.

### Commit

A saved snapshot of your code with a short message describing the change, like
"Add a search box". Commits stay on Replit until you **push** them.

### Container

A sealed box that holds an app plus everything it needs to run. Coolify runs
each app in its own container, so apps don't interfere with each other.

### Coolify

Free, open-source software that runs on a server and hosts web apps, similar
to how Replit hosts apps, but on a server you (or the admin) control. Website:
<https://coolify.io>.

### Deploy / deployment

Putting a version of the app live on the internet. Every deployment in Coolify
is listed under **Deployments**, with its log.

### DNS / DNS record

The internet's address book. A DNS record links a name like
`myapp.example.com` to the server. The admin sets these up.

### Docker Compose (`docker-compose.yaml`)

A recipe file describing an app made of several parts (for example a website
plus a database) and how they connect.

### Dockerfile

A recipe file with step-by-step instructions for building and starting one
app inside a container.

### Domain

A web address such as `myapp.example.com`. In this guide all addresses ending
in `example.com` are made-up examples.

### Environment variable

A named setting that the app reads when it starts, for example
`DATABASE_URL` or `OPENAI_API_KEY`. Used for secrets and for settings that
differ between Replit and Coolify. Replit calls these **Secrets**.

### Git

The system that records the history of the code (commits, branches, pushes).
Replit's **Git** tool gives you buttons for it.

### GitHub

A website that stores code repositories. It's the go-between: Replit sends
code there, and Coolify collects it from there. <https://github.com>.

### GitHub App

A connection set up by the admin that lets Coolify read the repositories
it has been granted access to and be notified when you push. This is separate
from Replit's permission to write to GitHub.

### HTTPS / certificate

The padlock in the browser's address bar. It means the connection is
encrypted. Coolify obtains certificates automatically once a domain points at
the server.

### Log

A running record of what's happening, in technical language. When something
goes wrong, the answer is usually in the last few lines.

### Organization (GitHub organization)

A shared team space on GitHub. For the recommended setup, the admin owns it
and invites you as a member before you connect Replit. The admin grants the
Coolify GitHub App access separately.

### Port

A numbered "door" on the server that the app listens on, for example `3000`.
Coolify needs to know the number (**Ports Exposes**) to send visitors to the
right door.

### Private repository

A repository only people and integrations granted access can see. The app's
website can still be public.

### Pull

Fetch changes from GitHub into Replit. Needed only if the code was changed
somewhere other than your Replit project.

### Push

Send your commits from Replit to GitHub. A push to the configured branch can
trigger a deployment of an existing Coolify app with Auto Deploy enabled.

### Recovery codes

One-time spare keys for your GitHub account, used if you lose your phone. Keep
them safe and private.

### Remote

Git's word for "the copy somewhere else", which in this guide means the copy
on GitHub. "Origin" is the usual name for it.

### Repl

Replit's older name for a project. Replit now lists your projects under
**Library** → **Projects**.

### Replit-only features

Services that only work while the app runs on Replit, such as Replit's
built-in database, file storage or login. They need replacing for Coolify.

### Repository (repo)

One project's folder on GitHub, including the full history of its code. You'll
have one repository per app.

### Secrets

Replit's name for environment variables that hold sensitive values. Coolify
keeps its own separate copy, under **Environment Variables**.

### Skill (Replit Skill)

A reusable set of instructions you add to your Replit workspace. The Agent
loads it when a task needs it. This project provides one for making apps
Coolify-ready, called **coolify-ready**, at
`replit-skill/coolify-ready/SKILL.md`. Inside a project, Replit loads skills
automatically from `.agents/skills/<name>/SKILL.md`.

### Two-factor authentication (2FA)

Logging in with your password **plus** a code from your phone (or a passkey).
Required by GitHub for people who publish code.
