# 1. Server und Coolify-Installation

[English](../../admin/01-server-and-coolify.md) · [Admin-Checkliste](README.md)

Kläre den Repository-Eigentümer und bestätige den Zugriff des Builders in
[Schritt 0](00-github-organization.md), bevor du hier beginnst.

## Voraussetzungen

- **Ein Linux-Server, den du verwaltest.** Ein VPS bei einem beliebigen Anbieter
  oder ein Rechner zu Hause reicht. Das Kit setzt keinen bestimmten Anbieter voraus.
  - Offizielle Mindestanforderungen: **2 CPU-Kerne, 2 GB RAM, 10 GB freier
    Speicherplatz**, auf amd64 oder arm64. Coolify läuft eventuell auch mit
    weniger, die Dokumentation empfiehlt das aber nicht.
  - Mehrere kleine Replit-Apps und ihre Builds brauchen mehr Ressourcen.
    **4 GB RAM und 40 GB Speicherplatz** sind ein guter Start. Wird der Server
    langsam, kannst du ihn später aufrüsten.
  - Zu den unterstützten Systemfamilien zählen Debian/Ubuntu (LTS),
    RHEL-basierte Systeme, SUSE, Arch, Alpine und Raspberry Pi OS (64 Bit).
    Die aktuelle Liste steht unter <https://coolify.io/docs/start-with-self-hosted>.
- **SSH-Zugriff als root** (oder mit einem Konto mit sudo-Rechten).
- **Eine eigene Domain**, für die du DNS-Einträge anlegen kannst. Hier verwenden wir `example.com`.
- **Offene Ports:** 22 (SSH), 80 und 443 (Webzugriff und Ausstellung von
  Let's-Encrypt-Zertifikaten). Bei der Ersteinrichtung ist das Coolify-Dashboard
  auch über Port **8000** erreichbar. Sobald das Dashboard über eine eigene
  Domain mit HTTPS erreichbar ist, kannst du den Port schließen (siehe unten).
  ⚠️ Prüfe die Portliste in der Installationsanleitung für deine Coolify-Version.
- **Ein Server zu Hause erfordert zusätzliche Schritte.** Du brauchst eine
  öffentliche IP-Adresse (oder einen Tunnel wie Cloudflare Tunnel) und eine
  Portweiterleitung für 80/443. Die Coolify-Wissensdatenbank beschreibt den
  Einsatz von Tunneln.

## Installieren

Nutze den offiziellen Ein-Befehl-Installer: <https://coolify.io/docs/start-with-self-hosted>.
Kopiere den Befehl nicht aus Anleitungen Dritter (auch nicht dieser hier).
Auf der offiziellen Seite bekommst du die aktuelle Version.

Nach der Installation:

1. Öffne `http://<server-ip>:8000` und **erstelle sofort das erste Konto**.
   Wer sich zuerst registriert, wird Admin der Instanz.
2. **Sichere `/data/coolify/source/.env`** an einem sicheren Ort außerhalb des
   Servers. Die Datei enthält vertrauliche Werte wie `APP_KEY`, mit dem Coolify
   Werte in seiner Datenbank verschlüsselt. Ohne die Datei kannst du ein Backup
   nicht wiederherstellen.

## Domain und HTTPS für das Dashboard einrichten

1. Lege im DNS einen **A-Eintrag** `coolify.example.com` → öffentliche
   IPv4-Adresse des Servers an (und bei IPv6 auch einen **AAAA**-Eintrag).
2. Öffne in Coolify **Settings** und setze **Domain** für die Instanz auf
   `https://coolify.example.com`. Durch `https://` fordert der Coolify-Proxy
   ein Let's-Encrypt-Zertifikat an.
3. Warte, bis die DNS-Änderung sichtbar ist, und öffne dann `https://coolify.example.com`.
4. Optional zur Absicherung: Sobald das Dashboard über HTTPS funktioniert,
   sperre Port 8000 in der Firewall.

⚠️ Prüfen: Der Menüpunkt für die Instanz-Domain (derzeit unter **Settings**) hat
sich zwischen Versionen geändert.

## Vor dem nächsten Schritt

- [ ] Das Dashboard ist unter `https://coolify.example.com` mit einem gültigen Zertifikat erreichbar.
- [ ] `.env` ist außerhalb des Servers gesichert.
- [ ] Dein Admin-Konto ist mit einem starken Passwort geschützt (und mit 2FA, falls deine Version das unterstützt).

Weiter: [DNS für Apps](02-dns.md)
