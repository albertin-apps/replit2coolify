# 5. Operations: limits, backups, updates

[Deutsch](../de/admin/05-operations.md) · [Admin checklist](README.md)

A non-engineer will produce many small apps, and some will misbehave. Some light guardrails
keep the server healthy.

## Resource limits

- Each application has a **Resource Limits** section where you can cap CPU and memory.
  Set a modest default (for example **512 MB memory** for a small web app) so one runaway
  app can't take the server down. Raise it per app when needed.
  ⚠️ Verify the section name in your Coolify version.
- Builds are memory-hungry. If deployments fail with out-of-memory errors, add swap or
  more RAM before blaming the app.
- Keep an eye on disk: old images and build cache accumulate. Coolify has cleanup settings
  for unused Docker images on the server. Check the server's settings and keep automatic
  cleanup enabled. ⚠️ Verify.
- Delete apps the builder no longer uses. Coolify has no billing limit to remind you.

## Backups

1. **Back up the Coolify instance database** (projects, settings, sources).
   **⚠️ Verify** the backup option in your version's instance settings.
2. **Back up app databases and persistent volumes separately.** The instance
   backup doesn't include them.
3. **Keep encrypted copies off-host.** Store the matching `APP_KEY` from
   `/data/coolify/source/.env` and the recovery credentials securely and
   separately from the backup archive. Never put secrets or database dumps in Git.
4. **Test a restore from off-host storage** to a separate recovery host. Use
   the matching key and verify that Coolify can decrypt restored settings and
   that you can recover app databases and volume contents independently.

<details>
<summary>Backup storage and recovery credentials</summary>

**⚠️ Verify:** Coolify-managed databases offer scheduled backups under
**Backups**, with an off-host S3-compatible destination under the team's
**S3 storages**. For persistent volumes (uploads, for example), use a volume
backup tool or export provider snapshots to encrypted off-host storage.

Keep an encrypted off-host copy of `.env` in restricted secret storage, along
with access to the backup store, decryption keys and any SSH credentials
needed for recovery. Confirm authorized admins can retrieve them if the
original host is gone. See [Coolify's restore instructions](https://coolify.io/docs/core/backup-and-recovery/instance-restore).

An infrastructure or configuration repository and the app source in GitHub
help you rebuild, but neither backs up the Coolify database or app state.

</details>

### Optional: report backup coverage via the API

1. In **Keys & Tokens → API Tokens** of the team to audit, create a
   short-lived **read** token only. Repeat per team if needed. ⚠️ Verify:
   v4.7.13 source exposes `GET /api/v1/databases` and
   `GET /api/v1/databases/{uuid}/backups` with that ability and database
   access; the script has not been run against a live instance.
2. Set `COOLIFY_URL` to the trusted HTTPS origin (e.g.
   `https://coolify.example.com`) and load `COOLIFY_BACKUP_TOKEN` from your
   secret store into the shell environment. With Bash, curl and jq, run
   `bash examples/coolify-backup-report.sh` from the kit root
   ([script](../../examples/coolify-backup-report.sh)).
3. Check each `schedules` list: empty means no schedules, `enabled: false`
   means disabled, and `last_started_at` / `last_status` show the last
   recorded attempt (null means unknown). This covers standalone Coolify
   databases in the token's team, not volume or instance backups, and
   doesn't prove a backup can be restored. Keep restore tests manual on a
   disposable target. Revoke the token in **API Tokens** when finished.

## Migrate an existing setup

Don't run the fresh-install steps on a host with workloads. Before changing
hosts, review Coolify's separate [instance restore](https://coolify.io/docs/core/backup-and-recovery/instance-restore)
and [application migration](https://coolify.io/docs/applications/operations/migrate-between-instances)
procedures against your version and layout. Plan data copies, a test restore,
cutover and rollback before changing DNS or replacing the old controller.
Keep the old environment intact until the replacement is verified.

## Updates

- Coolify can update itself from the dashboard (and optionally automatically; see
  instance settings). Read release notes before big jumps; Coolify moves fast.
- Keep the OS patched (`unattended-upgrades` on Debian/Ubuntu or equivalent).

## Monitoring and notifications

- Under **Notifications**, connect an email, Discord, Telegram or similar channel so you
  (and optionally the builder) hear about failed deployments and backups.
  ⚠️ Verify available channels.
- Optionally enable server metrics (Sentinel) to see CPU/RAM per server.

## AI usage: who pays, and per-app keys

Replit's built-in AI ("Replit managed") is billed to the Replit account and
doesn't work on Coolify. Apps with AI features need their own provider key
([builder guide](../builder/ai-providers.md)).

- Agree who pays for each app's AI usage: the builder's own API account, or a
  shared one you manage. A ChatGPT, Claude or Grok chat subscription doesn't
  cover API usage.
- Use one key per app, with a spending limit or budget at the provider, so you
  can see each app's costs and revoke one key without affecting others.
- Keys live only in Coolify's environment variables and Replit Secrets. If you
  hold the provider account, enter the key in Coolify yourself rather than
  receiving it in chat.

## Security basics

- Use SSH keys, disable password SSH login, and keep a firewall that only allows 22/80/443.
- Never paste API tokens, `.env` contents or server IPs into public issues, chats or this
  repository.
- Teach the builder (the builder docs do this) that secrets go in Coolify's environment
  variables, never in code.

Next (optional): [API automation](06-api-automation.md)
