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

What to back up, from most to least important:

1. **`/data/coolify/source/.env`**: secrets needed to restore Coolify (see install page).
2. **Application databases** created in Coolify: each database has a **Backups** tab with
   scheduled backups, optionally to S3-compatible storage. Configure an off-server S3
   destination (any S3-compatible provider) under the team's **S3 storages**.
3. **Coolify's own database** (your projects, settings, sources): the instance settings
   include a backup option for it. ⚠️ Verify location/name in your version.
4. **Persistent volumes** used by apps (uploads etc.): not covered by database backups. Use
   your server provider's snapshots or a volume backup tool.

The **code itself** is safe in GitHub, which is one of the main reasons this kit insists on
GitHub as the middle step.

Test a restore at least once. A backup you've never restored isn't proven to work.

The Coolify instance backup does not include workload databases or persistent
volumes. Back them up and test restoration separately.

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

## Security basics

- Use SSH keys, disable password SSH login, and keep a firewall that only allows 22/80/443.
- Never paste API tokens, `.env` contents or server IPs into public issues, chats or this
  repository.
- Teach the builder (the builder docs do this) that secrets go in Coolify's environment
  variables, never in code.

Next (optional): [API automation](06-api-automation.md)
