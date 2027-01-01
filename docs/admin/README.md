# Admin guide: one-time Coolify setup

[Deutsch](../de/admin/README.md) · [Kit overview](../../README.md)

This part of the kit is for the **admin**, meaning the person who runs the Coolify server.
The **builder** (the person creating apps on Replit) has a separate guide in
[`docs/builder/`](../builder/README.md).

Start with GitHub in step 0, before setting up the server or connecting Replit.
On the recommended path, you set up GitHub and Coolify **once**. The builder
then creates private repositories and adds apps on the separate deployment host.
After the first deploy, pushes to GitHub redeploy the app when auto-deploy is enabled.

> **Placeholders only.** These docs use `coolify.example.com` for the dashboard
> and `*.apps.example.com` for apps. Replace them with your own domain, and don't
> commit real hostnames, IP addresses or tokens to a public fork of this repo.

## Who does what

Before buying or installing, ask whether the builder needs to add apps or
just update them. Choose [separate hosts for self-service (recommended) or
one host with admin-created apps](01-server-and-coolify.md#choose-before-buying-or-installing).

| Task | Admin | Builder |
|---|---|---|
| Set up the GitHub organization and enable member creation of private repos | ✅ | Accept the invitation and confirm access |
| Prepare the management and deployment hosts and install Coolify | ✅ | |
| Domain, DNS and HTTPS | ✅ | |
| Install the Coolify GitHub App for **All repositories** in the dedicated org | ✅ | |
| Create a personal GitHub account | help if needed | ✅ ([builder step 1](../builder/01-create-github-account.md)) |
| Create private app repositories | Only if repository creation is admin-managed | ✅ (self-service) |
| Make a Replit app "Coolify-ready" and push it to GitHub | | ✅ (with the [Replit skill](../../replit-skill/README.md)) |
| Add each new app in Coolify | Single-host alternative | ✅ (self-service) |
| Redeploy after changes | automatic when enabled | push to the configured branch on GitHub |

## Checklist

0. [GitHub organization and builder handoff](00-github-organization.md): enable private repository creation and confirm builder access.
1. [Server and Coolify install](01-server-and-coolify.md): choose a host layout, install, configure HTTPS and validate the deployment target.
2. [DNS for apps](02-dns.md): wildcard (recommended) or one record per app.
3. [GitHub App and repository access](03-github-app.md): install for all repositories in the dedicated organization.
4. [Builder access](04-builder-access.md): set up self-service or follow the single-host alternative; test a disposable deploy and a push.
5. [Operations](05-operations.md): resource limits, backups, updates.
6. *(Optional, advanced)* [Automating "add new app" with the Coolify API](06-api-automation.md).
7. *(Recovery)* [Reset a builder's Coolify 2FA](07-reset-builder-2fa.md) when they're locked out.

## How this was verified

Checked against the official Coolify documentation (<https://coolify.io/docs>) in
December 2026. Coolify changes fast, and menu labels in particular move between
releases. Wherever a page says **⚠️ Verify**, read the linked official page before
relying on it. Corrections are welcome.

- **Source review:** team, server and private-source permissions checked
  against Coolify v4.7.13, rechecked on 2026-12-31. **⚠️ Verify** on other releases.
- **Live builder UAT, 2026-12-31 (v4.7.13):** the builder created a private org
  repo, which appeared after refreshing the GitHub App wizard. A disposable
  app deployed to a separate workload host, HTTPS worked, a GitHub push
  triggered redeployment, and the tested instance-settings and server-admin
  actions were denied for the builder.
- **Still pending:** first real app: Replit Git-pane first push, skill-driven
  preparation, Docker build and first deployment.

Official pages used:

- Self-hosted install: <https://coolify.io/docs/start-with-self-hosted>
- Domains and wildcard domains: <https://coolify.io/docs/core/networking/domains>
- GitHub App source: <https://coolify.io/docs/applications/sources/github/app>
- Team roles and permissions: <https://coolify.io/docs/core/team/roles-and-permissions>
- API, create an app from a private GitHub App repo: <https://coolify.io/docs/api/endpoints/applications/create-private-github-app-application>
