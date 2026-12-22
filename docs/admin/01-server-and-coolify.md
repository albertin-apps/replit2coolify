# 1. Server and Coolify install

[Deutsch](../de/admin/01-server-and-coolify.md) · [Admin checklist](README.md)

Agree on repository ownership and confirm the builder's access in
[step 0](00-github-organization.md) before starting here.

## Prerequisites

- **A Linux server you control.** Any VPS provider or a machine at home will do.
  This kit doesn't need any particular hosting company.
  - Official minimum: **2 CPU cores, 2 GB RAM, 10 GB free disk**, on amd64 or arm64.
    Coolify can run on less, but the docs don't recommend it.
  - Several small Replit apps plus their builds will want more. **4 GB RAM and 40 GB disk**
    is a comfortable start; resize the server later if it gets slow.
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

After installing:

1. Open `http://<server-ip>:8000` and **create the first account straight away**.
   Whoever registers first becomes the instance admin.
2. **Back up `/data/coolify/source/.env`** somewhere safe and off the server. It holds
   secrets such as `APP_KEY`, which encrypts values in Coolify's database. You can't
   restore a backup without it.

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

## Before you continue

- [ ] Dashboard reachable at `https://coolify.example.com` with a valid certificate
- [ ] `.env` backed up off the server
- [ ] Your admin account protected with a strong password (and 2FA if offered in your version)

Next: [DNS for apps](02-dns.md)
