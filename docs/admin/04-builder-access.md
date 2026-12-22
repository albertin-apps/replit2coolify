# 4. Builder access

[Deutsch](../de/admin/04-builder-access.md) · [Admin checklist](README.md)

Decide who clicks **"add new app"** in Coolify. This choice only covers creating
each app the first time; after that, pushes to the configured branch redeploy it
if auto-deploy is enabled.

## Option A: admin adds each app (simplest for the builder)

The builder messages you "new repo: `family-apps/recipes`" and you:

1. **Project → + New → Private Repository (with GitHub App)** → pick the repo.
2. Check the build settings (see the checklist below) and set the domain.
3. Add any environment variables / secrets the builder sends you **through a private
   channel**, never in a chat that gets shared publicly.
4. Deploy, then send the builder the link.

Pros: the builder never sees Coolify. Cons: every new app waits for you.
If this becomes a chore, see [API automation](06-api-automation.md).

## Option B: invite the builder as a Coolify team member

1. In Coolify open **Teams → Members → Invite** and enter the builder's email.
   Depending on your setup, Coolify either emails an invitation (requires email/SMTP set
   up in Coolify settings) or shows an **invitation link** you can send yourself.
   ⚠️ Verify the exact invite flow for your version.
2. Choose a role. From the official roles page
   (<https://coolify.io/docs/core/team/roles-and-permissions>):
   - **Member** is read-only for team resources by default. You can grant access to
     specific projects, environments or resources.
   - **Admin** can deploy and operate resources, manage servers and credentials, and
     invite Members/Admins.
   - **Owner** additionally controls who else is an Owner.
3. Recommended for a non-engineer:
   - Create a dedicated **project** (for example `Family apps`) and give the builder a
     **Member** role with access granted to that project, so they can create and deploy
     apps there without touching servers or instance settings.
     ⚠️ Verify that your Coolify version supports per-project access for Members and that
     the granted level allows creating applications. If it doesn't, use a **separate team**
     for the builder where they are Admin, with only the GitHub source and server
     you've chosen to share.
   - Avoid giving them Admin/Owner on your **default (root) team**. On self-hosted Coolify,
     Admins/Owners of the default team can change instance-wide settings.

Pros: the builder is fully self-service. Cons: one more account and UI to learn.
The builder docs ([`docs/builder/`](../builder/README.md)) explain the Coolify steps in plain
language.

## Build settings checklist (for whoever adds the app)

The [Replit skill](../../replit-skill/README.md) is designed to leave each repo in a state
where these defaults work. Check that:

- **Build pack:** Coolify's default automatic build pack (Nixpacks, or Railpack in newer
  versions) for most Node/Python apps. Use **Dockerfile** if the repo contains one.
  ⚠️ Verify which build packs your version offers.
- **Port:** "Ports Exposes" matches the port the app listens on (the skill should document
  it in the repo, often `3000`, `5000` or `8080`). The app must listen on `0.0.0.0`, not
  `localhost`.
- **Domain:** `https://<name>.apps.example.com`.
- **Environment variables:** everything the app used from Replit **Secrets** must be
  re-entered in Coolify. Replit Secrets are **not** copied to GitHub (and must never be).
- **Databases:** if the app used Replit's built-in database/Postgres, create a database in
  Coolify (**+ New → Database**) and set `DATABASE_URL`. Data migration is a separate,
  manual step.
- **Auto deploy:** on by default with a GitHub App source. Leave it on.

Next: [Operations](05-operations.md)
