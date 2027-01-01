# 4. Builder access

[Deutsch](../de/admin/04-builder-access.md) · [Admin checklist](README.md)

Does the builder need to create new apps, or only update existing ones?
Choose the [server setup](01-server-and-coolify.md) before inviting them.
Separate hosts are recommended for self-service. A single host is an
admin-managed alternative. In either path, pushes to the configured branch
redeploy an existing app when **Auto deploy** is enabled.

## Recommended: builder self-service on a separate deployment host

1. Create a dedicated team and switch to it. A team owns its own resources;
   it does not inherit the default team's server or Git credentials. Confirm the
   team owns the [validated deployment server](01-server-and-coolify.md) and
   configure its SSH credentials, [GitHub App source](03-github-app.md),
   project and environment in that team. Use the dedicated organization's
   installation with **All repositories** so new private repos need no per-app approval.
2. Invite the builder as a **Member** under **Teams → Members → Invite**.
   **⚠️ Verify:** your release may send email (requires SMTP) or show an invite
   link. Member access is read-only by default. For private GitHub App
   self-service, grant **team-wide Write** in this dedicated team. It covers
   environment Write, placement on the team's ordinary deployment server and
   use of the team GitHub source. For deploy/redeploy actions, verify that
   **Deploy** access is effective (Write includes Deploy in this release).
   Write also lets the builder read team resource secrets; keep unrelated
   workloads and credentials out of the team.
3. Ask the builder to accept the invite, sign in with their own account and
   switch to the named team. Have them confirm they can select the intended
   environment, eligible server and private repo, then create a disposable app
   and run the deployment checks below. Confirm that their Member account
   cannot change instance settings or manage servers.

<details>
<summary>⚠️ Verify: placement, first app and narrower access</summary>

Permissions checked in the Coolify v4.7.13 source on 2026-12-31.
Recheck [placement](https://github.com/coollabsio/coolify/blob/v4.7.13/app/Policies/ServerPolicy.php)
and [credential use](https://github.com/coollabsio/coolify/blob/v4.7.13/app/Policies/ResourceCreatePolicy.php)
against your version.

- `localhost` requires administrative placement permission. Project Write
  does not make it eligible for a regular builder.
- An ordinary server requires team-wide Write **or** Write on a resource
  already on that server. Project Write alone does not open an empty server.
  If team-wide Write is too broad, have the admin create the initial resources
  and grant narrowly scoped access for operating them (including Deploy).
  Even where placement is allowed, choosing a team GitHub App for a new
  resource requires team-wide Write. Operating an existing app that retains
  its source is different.
- Keep builders out of **Owner/Admin** in the default (root) team; those
  roles can administer the self-hosted instance. Admin in a separate team
  avoids those instance powers but can still manage that team's servers and
  credentials; it is not a limited app role.
- Missing server? Check active team, ownership/registration, SSH and validation,
  **Builds only**, then placement permissions. Don't promote the builder to fix
  an empty list. See [builder troubleshooting](../builder/troubleshooting.md).

</details>

## Alternative: the admin adds each app on one host

The builder sends the repository (`<org>/recipes`), branch and deploy notes.
As the default-team admin:

1. **⚠️ Verify:** in the project, select **+ New → Git Repository (with GitHub App)**,
   then the validated `localhost` target and the repository.
2. Check the build settings below and set the domain.
3. Add any environment variables and secrets the builder shares **through a
   private channel**, never in a publicly shared chat.
4. Run the deployment checks below and send the builder the link.

The builder doesn't need Coolify access. Every new app waits for the admin.
[API automation](06-api-automation.md) is optional and does not grant self-service access.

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
- **Auto deploy:** confirm it is enabled for the app and the intended branch.

## Verify either path

1. Confirm the intended target is validated for deployments and the GitHub
   App can read the repository. Set runtime secrets, persistent volumes and
   database access before deploying. Plan separate [workload backups](05-operations.md#backups):
   backing up Coolify itself does not back up app data.
2. Deploy a disposable app. Open its app URL and confirm DNS points at the
   deployment host and HTTPS is valid.
3. Push a visible change to the configured branch. Confirm a new entry under
   **Deployments** and the updated page at the same URL.

<details>
<summary>Live builder UAT: Coolify v4.7.13, 2026-12-31</summary>

The builder created a private repository in the organization. It appeared
after refreshing the GitHub App wizard. A disposable app deployed to a
separate workload host, HTTPS worked, and a GitHub push triggered redeployment.
The tested instance-settings and server-administration actions were denied.

**Still pending for the first real app:** first push from the Replit Git pane,
skill-driven preparation, Docker build and first deployment.

</details>

Next: [Operations](05-operations.md)
