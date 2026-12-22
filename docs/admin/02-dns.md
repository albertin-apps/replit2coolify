# 2. DNS for apps

[Deutsch](../de/admin/02-dns.md) · [Admin checklist](README.md)

Each app the builder makes needs a web address. There are two ways to provide them.

## Option A: wildcard DNS (recommended)

Set it up once, and every new app automatically gets an address under `apps.example.com`.

1. At your DNS provider, add a **wildcard A record**:

   | Type | Name | Value |
   |---|---|---|
   | A | `*.apps` | your server's public IPv4 |

   (Add a matching AAAA record if you use IPv6.)
2. In Coolify, open **Servers** → your server → **General**, and set **Wildcard Domain** to
   `https://apps.example.com`. Save.
3. From now on, a new application gets an auto-generated domain under `apps.example.com`.
   Rename it to something friendly in the app's **Domains** field before the first deploy,
   for example `https://recipes.apps.example.com`.

Notes:

- Keep the `https://` prefix. With it, Coolify's proxy obtains a Let's Encrypt certificate
  for each app domain on first deploy.
- Coolify issues a separate certificate per app domain, not a wildcard certificate, by
  default. That's fine for a handful of apps. With dozens of apps, or to avoid Let's Encrypt
  rate limits, see Coolify's docs on wildcard certificates with a DNS challenge.
  ⚠️ Verify for your Coolify version.
- **Don't** switch the default `sslip.io` domains to `https://`. The official docs warn that
  Let's Encrypt rate-limits the shared sslip.io zone, so issuance fails. Use your own domain
  for HTTPS.

Official reference: <https://coolify.io/docs/core/networking/domains>

## Option B: one DNS record per app

If you can't or don't want to use a wildcard, add an A record for each app
(`recipes.apps.example.com` → server IP) before deploying it, and type the full
`https://…` address into the app's **Domains** field in Coolify.

The downside: every new app needs you (the DNS owner) involved, which defeats much of the
"builder can do it alone" goal.

## Custom domains the builder already owns

If the builder has their own domain for an app (for example one used with Replit before),
point that domain's A record at the server and add it to the app's **Domains** field in
Coolify. Remove the domain from Replit's deployment settings first, so the two platforms
don't both try to claim it.

Next: [GitHub App and repository access](03-github-app.md)
