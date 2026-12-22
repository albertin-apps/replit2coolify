# Admin guide: one-time Coolify setup

[Deutsch](../de/admin/README.md) · [Kit overview](../../README.md)

This part of the kit is for the **admin**, meaning the person who runs the Coolify server.
The **builder** (the person creating apps on Replit) has a separate guide in
[`docs/builder/`](../builder/README.md).

Start with GitHub in step 0, before setting up the server or connecting Replit.
You do the setup below **once**. Each new app still needs to be added in Coolify.
After the first deploy, the builder's day-to-day loop is: build on Replit, push
to GitHub, and let Coolify redeploy if auto-deploy is enabled.

> **Placeholders only.** These docs use `coolify.example.com` for the dashboard
> and `*.apps.example.com` for apps. Replace them with your own domain, and don't
> commit real hostnames, IP addresses or tokens to a public fork of this repo.

## Who does what

| Task | Admin | Builder |
|---|---|---|
| Prepare the GitHub organization and agree who creates private repos | ✅ | ✅ (accept the invitation and confirm access) |
| Prepare a server and install Coolify | ✅ | |
| Domain, DNS and HTTPS | ✅ | |
| Connect Coolify to GitHub (GitHub App) | ✅ | |
| Create a personal GitHub account | help if needed | ✅ ([builder step 1](../builder/01-create-github-account.md)) |
| Make a Replit app "Coolify-ready" and push it to GitHub | | ✅ (with the [Replit skill](../../replit-skill/README.md)) |
| Add each new app in Coolify | ✅ | ✅ if invited; see [Builder access](04-builder-access.md) |
| Redeploy after changes | automatic when enabled | push to the configured branch on GitHub |

## Checklist

0. [GitHub organization and builder handoff](00-github-organization.md): decide who owns the repositories, confirm the builder's access, and share who will create them.
1. [Server and Coolify install](01-server-and-coolify.md): prerequisites, install, dashboard domain and HTTPS.
2. [DNS for apps](02-dns.md): wildcard (recommended) or one record per app.
3. [GitHub App and repository access](03-github-app.md): all repos, selected repos, or a shared GitHub organization.
4. [Builder access](04-builder-access.md): invite the builder to Coolify, or keep Coolify admin-only.
5. [Operations](05-operations.md): resource limits, backups, updates.
6. *(Optional, advanced)* [Automating "add new app" with the Coolify API](06-api-automation.md).

## How this was verified

Checked against the official Coolify documentation (<https://coolify.io/docs>) in
December 2026. Coolify changes fast, and menu labels in particular move between
releases. Wherever a page says **⚠️ Verify**, read the linked official page before
relying on it. Corrections are welcome.

Official pages used:

- Self-hosted install: <https://coolify.io/docs/start-with-self-hosted>
- Domains and wildcard domains: <https://coolify.io/docs/core/networking/domains>
- GitHub App source: <https://coolify.io/docs/applications/sources/github/app>
- Team roles and permissions: <https://coolify.io/docs/core/team/roles-and-permissions>
- API, create an app from a private GitHub App repo: <https://coolify.io/docs/api/endpoints/applications/create-private-github-app-application>
