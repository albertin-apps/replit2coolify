---
name: coolify-ready
description: 'Prepare existing or new Replit apps for Docker and Coolify while keeping Replit Run working. Use when asked to migrate Replit hosting, make a Repl portable, or build a new app that can deploy to Coolify.'
---

# Prepare a Replit app for Coolify

Work in the current project, not on a live deployment. Explain each consequential choice in everyday language. Limit changes to what this app needs. Do not push to GitHub, publish on Replit, deploy in Coolify, access live data, or change DNS as part of this preparation.

## Pick the starting point

**Existing app:** Before editing, inspect the files and report what you found, what can change safely, and what needs a decision. Identify the language, framework, lockfiles, build and start commands, `.replit`/Nix setup, listening address and port, web processes and workers, databases, logins, uploads, and environment variable **names**. Follow actual code references, including frontend calls, callbacks, CORS, scheduled jobs, and platform-specific APIs. Check Replit Run and key features if you can do so without touching production. Keep the existing behavior and data paths until replacements and any migration are approved; use a branch or copy if available.

**New app:** Confirm what it needs to store, whether anyone must sign in, and whether it has background work. Start with standard runtime tooling and no Replit-only runtime dependencies. Add a database, storage provider, or login service only if needed. If starting from a scaffold, inspect it for platform dependencies before adding features. Verify the app in both environments as you go.

## Make platform dependencies explicit

Choose the simplest compatible option for this app. Before changing where data lives, how accounts work, what must be paid for, or what users will experience, explain the trade-off and wait for approval. Ask only the questions that block the next step. Continue independent work and list any blocker; don't switch to a new empty backend or silently bypass a feature.

| What to look for | How to make it portable |
|---|---|
| Replit Database or a Replit-managed SQL connection | Identify the actual database. Keep compatible Postgres code and accept a runtime `DATABASE_URL`; for proprietary key/value APIs, adapt the storage interface to standard Postgres or, for suitable single-instance apps, SQLite on a persistent volume. Document schema setup, an approved export/import path, and how to verify the result. A new database starts empty. |
| Replit Auth or platform-only identity | Preserve authentication and authorization. Ask the owner before changing sign-in; use a standard provider/protocol or an established framework auth library where appropriate. Plan account mapping, roles, callback URLs, and how returning users will get access; never fake logins or assume sessions or identities transfer. |
| Replit Object Storage or files on local disk | Identify the private/public access model. Use S3-compatible storage or a persistent volume where appropriate, with equivalent access controls. Document an approved copy and verification plan for existing uploads and what to do about old links. |
| Replit Secrets | Read normal environment variables in the code. Keep values in Replit Secrets for Replit and Coolify runtime environment settings for deployment; don't copy the values between platforms yourself. Keep `.env.example` names and safe dummy values only. |
| `.replit`, Nix-only tooling, or Replit preview URLs | Keep a working Replit Run configuration, but give the container its own standard build and production start commands. Make public origins and callback bases configurable, or use same-origin relative URLs when possible. Use placeholders such as `https://app.example.com` in docs; keep real deployment values in each environment's settings. |

For existing data, document backup and restore, export/import, access checks, sample record/file comparisons, cutover, and rollback as applicable. Plan for writes made after the backup; never copy live data, change DNS, or cut over without separate approval. Don't claim a migration is done just because the new app starts.

## Make the app build and run

1. Add or adapt a production `Dockerfile` using the existing lockfile and supported runtime. Use the actual production build/start commands, not a development or hot-reload server. For multiple processes that must deploy together, add `docker-compose.yaml` with explicit services, health checks where useful, and named volumes for state. Use Dockerfiles for custom images. Use internal service names for private networking; do not publish database or worker ports. A separate Coolify-managed database need not become a Compose service.
2. Make the web process listen on `0.0.0.0` and use the runtime `PORT` environment variable with a documented default (for example `8080`). If using a static server or framework with fixed config, configure its entrypoint or server template to honor `PORT` too. Keep Replit Run using a compatible host and port mapping. Record the internal HTTP port in the deploy notes so Coolify's routing can match the listener; `EXPOSE` alone does not set or publish it.
3. Add `.dockerignore` and make sure `.gitignore` protects secrets and local data as well. Exclude `.env` and secret variants, private keys, local databases, backups, and other sensitive or unnecessary build files, without excluding required lockfiles or source. Keep `.env.example` trackable. Never print or commit values from environment settings, bake them into images, or pass runtime credentials as build arguments. If you find a tracked secret, warn without displaying it; stop before sharing code and tell the owner to rotate it and address the exposed history.
4. Create `.env.example` with only the variable names this app actually reads, plus safe examples or empty values. Explain which settings are required, optional, build-time/public, or runtime/private in `DEPLOY_NOTES.md`. Never add a placeholder secret that the production app silently accepts as a real credential.
5. In `DEPLOY_NOTES.md`, give the owner the build type, repository subfolder and exact build-file path, web service if using Compose, internal port and matching `PORT` value, optional safe health-check URL path, environment variable names and where each value comes from, and any volumes and container mount paths. State whether to create a database in Coolify, its engine/version requirements, how to connect privately, and when/how to apply schema changes. Explain how to keep Replit Run working, what's needed for data or login migration, and how to verify and roll back. Say **not needed** where applicable.
6. If Docker is available, build locally and run the container with disposable settings and sample data. For Compose, validate the configuration and run the required services. Verify the app answers on the documented port and on an alternate `PORT` with host/container routing adjusted; exercise the main user path and, if relevant, persistence across container recreation with the same volume. Check Replit Run and its main user path separately. If Docker or a test service isn't available, run the checks you can and give the exact remaining commands and expected results using placeholders. Separate passed, failed, and not run; a Replit preview isn't a Docker test.

Finish in plain language: what changed, whether Replit Run and Docker worked, which decisions or data steps are still open, and the next thing the owner needs to do. Point them to `DEPLOY_NOTES.md` rather than dumping commands or secret values into chat.
