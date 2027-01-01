# 1. Server and Coolify install

[Deutsch](../de/admin/01-server-and-coolify.md) · [Admin checklist](README.md)

Agree on repository ownership and confirm the builder's access in
[step 0](00-github-organization.md) before starting here.

## Choose before buying or installing

1. **Recommended: separate hosts for builder self-service.** Run Coolify on a
   management host and deploy apps on a separately registered host or VM. The
   admin prepares the builder's team, server and GitHub source once. An invited
   **Member** with the [required access](04-builder-access.md) can then create
   and deploy new apps without the admin.
2. **Alternative: one host, admin-managed creation.** Run Coolify and apps on
   `localhost`. The admin adds every app and enables GitHub auto-deploy.
   The builder can push updates without a Coolify account or a second VPS.
   **⚠️ Verify:** regular members can't create apps on `localhost` in v4.7.13;
   inviting the builder does not turn this into the self-service path.

<details>
<summary>Security, sizing and recurring costs</summary>

Teams separate resource ownership, not operating systems. Linux users or Docker
containers on one host don't give management and workloads separate OS/VM
boundaries. Separate hosts reduce shared-host risk, but don't isolate untrusted
tenants: Coolify retains privileged SSH access to connected hosts. Only run
trusted code and deployment configurations; don't hand arbitrary builders host
access, privileged containers, or the Docker socket. See Coolify's
[security model](https://coolify.io/docs/core/security-model).

Budget for each host and domain renewals; off-host backup storage and a
dedicated/static public address may cost extra if needed. A provider API is
optional automation, not a prerequisite for normal SSH-based deployment.

</details>

## Prerequisites

- **A Linux server you control.** Any VPS provider or a machine at home will do.
  This kit doesn't need any particular hosting company.
  - Official management-host minimum: **2 CPU cores, 2 GB RAM, 10 GB free disk**,
    on amd64 or arm64. A less expensive machine can run the dashboard.
  - Size builds, apps and databases separately. Reserve the larger machine for
    workloads, or budget for both roles together on a single host.
  - Supported OS families include Debian/Ubuntu (LTS), RHEL-family, SUSE, Arch, Alpine and
    64-bit Raspberry Pi OS. Check the current list:
    <https://coolify.io/docs/start-with-self-hosted>.
- **SSH access as root** (or a user with sudo).
- **A domain name you control** where you can add DNS records, written here as `example.com`.
- **Open ports:** 22 (SSH), 80 and 443 (web, plus Let's Encrypt certificate issuance).
  During first setup Coolify's dashboard is also served on port **8000**; you can close that
  port once the dashboard has a domain with HTTPS (see below).
  ⚠️ Verify the port list in the install docs for your Coolify version.
- **A home server needs extra steps.** You'll need a public IP (or a tunnel such as
  Cloudflare Tunnel) and port forwarding for 80/443. Coolify's docs cover tunnels in their
  knowledge base.

## Install

Follow the official one-command installer: <https://coolify.io/docs/start-with-self-hosted>.
Don't copy the command from third-party guides (including this one); use the official page
so you get the current version.

Use a fresh host. If you already have workloads, stop and use a separately
reviewed [migration plan](05-operations.md#migrate-an-existing-setup) instead.

After installing:

1. Open `http://<server-ip>:8000` and **create the first account straight away**.
   Whoever registers first becomes the instance admin.
2. **Back up `/data/coolify/source/.env`** in encrypted off-host storage. It
   contains the `APP_KEY` needed to decrypt values in the matching instance
   database backup. Keep the key and recovery credentials separate from the
   database backup. Never commit secrets or database dumps to Git.

## Give the dashboard a domain and HTTPS

1. Add a DNS **A record** `coolify.example.com` → your server's public IPv4
   (and an **AAAA** record if you use IPv6).
2. In Coolify, open **Settings** and set the instance's **Domain** to
   `https://coolify.example.com`. Including `https://` makes Coolify's proxy
   request a Let's Encrypt certificate for it.
3. Wait for DNS to propagate, then open `https://coolify.example.com`.
4. Optional hardening: once the HTTPS dashboard works, block port 8000 in your firewall.

⚠️ Verify: the exact menu label for the instance domain (currently under **Settings**) has
moved between releases.

## Prepare the deployment target

1. **Separate hosts (recommended):** create and switch to the intended builder team first.
   Follow [Add a server](https://coolify.io/docs/core/infrastructure/servers/add-server)
   to register the deployment host over SSH in that team. Verify SSH reachability
   from the management host, then validate the server in Coolify.
   **⚠️ Verify:** validation can install software or restart Docker. Use a fresh
   deployment host, or review the impact before validating an existing one.
2. **One host (alternative):** use `localhost` in the default team as the admin.
   Check that Coolify can reach it over SSH and that it is validated for deployments.
3. **⚠️ Verify (both paths):** check that the target is usable for **application deployments**, not
   **Builds only**. Point app DNS at the deployment host and dashboard DNS at the
   management host (the same host in the single-host path).

## Before you continue

- [ ] Dashboard reachable at `https://coolify.example.com` with a valid certificate
- [ ] Encrypted off-host backups planned for the Coolify DB and app data; the
  matching `.env` and recovery credentials are stored separately. A config
  repository is not a backup. [Test a restore from off-host storage](05-operations.md#backups).
- [ ] Your admin account protected with a strong password (and 2FA if offered in your version)

Next: [DNS for apps](02-dns.md)
