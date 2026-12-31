# 1. Server und Coolify-Installation

[English](../../admin/01-server-and-coolify.md) · [Admin-Checkliste](README.md)

Kläre den Repository-Eigentümer und bestätige den Zugriff des Builders in
[Schritt 0](00-github-organization.md), bevor du hier beginnst.

## Vor dem Kauf oder der Installation entscheiden

1. **Empfohlen: getrennte Hosts für selbstständige Builder.** Coolify läuft auf
   einem Verwaltungsserver, Apps auf einem separat registrierten Host oder
   einer VM. Der Admin richtet Team, Server und GitHub-Quelle einmalig ein.
   Ein eingeladener **Member** mit den [nötigen Rechten](04-builder-access.md)
   kann danach neue Apps ohne Admin anlegen und bereitstellen.
2. **Alternative: ein Host, der Admin legt Apps an.** Coolify und Apps laufen
   auf `localhost`. Der Admin legt jede App an und aktiviert GitHub Auto Deploy.
   Der Builder kann Änderungen pushen, ohne ein Coolify-Konto oder einen
   zweiten VPS zu brauchen. **⚠️ Prüfen:** Reguläre Mitglieder können in
   v4.7.13 keine Apps auf `localhost` anlegen. Eine Einladung ändert das nicht.

<details>
<summary>Sicherheit, Ressourcen und laufende Kosten</summary>

Teams trennen die Zuständigkeit für Ressourcen, nicht die Betriebssysteme.
Linux-Benutzer oder Docker-Container auf einem Host schaffen keine getrennten
OS-/VM-Grenzen für Verwaltung und Apps. Getrennte Hosts senken das Risiko eines
gemeinsamen Hosts, isolieren aber keine nicht vertrauenswürdigen Nutzer: Coolify
behält privilegierten SSH-Zugriff auf verbundene Hosts. Führe nur vertrauenswürdigen
Code und Deployment-Konfigurationen aus. Gib Buildern nicht pauschal Hostzugriff,
privilegierte Container oder den Docker-Socket. Siehe Coolifys
[Sicherheitsmodell](https://coolify.io/docs/core/security-model).

Plane laufende Kosten pro Host und die Domain-Verlängerung ein. Externer
Backup-Speicher und eine dedizierte oder statische öffentliche Adresse können
bei Bedarf extra kosten. Eine Anbieter-API ist optional zur Automatisierung,
keine Voraussetzung für Deployments per SSH.

</details>

## Voraussetzungen

- **Ein Linux-Server, den du verwaltest.** Ein VPS bei einem beliebigen Anbieter
  oder ein Rechner zu Hause reicht. Das Kit setzt keinen bestimmten Anbieter voraus.
  - Offizielles Minimum für den Verwaltungsserver: **2 CPU-Kerne, 2 GB RAM,
    10 GB freier Speicherplatz**, auf amd64 oder arm64. Für das Dashboard kann
    der günstigere Rechner reichen.
  - Plane Ressourcen für Builds, Apps und Datenbanken separat ein. Nutze dafür
    den größeren Rechner oder plane bei einem Host Kapazität für beide Rollen ein.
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

Nutze einen frischen Host. Wenn bereits Apps laufen, stoppe hier und verwende
einen separat geprüften [Migrationsplan](05-operations.md#eine-bestehende-installation-umziehen).

Nach der Installation:

1. Öffne `http://<server-ip>:8000` und **erstelle sofort das erste Konto**.
   Wer sich zuerst registriert, wird Admin der Instanz.
2. **Sichere `/data/coolify/source/.env`** verschlüsselt außerhalb des Servers.
   Der enthaltene `APP_KEY` entschlüsselt Werte im passenden Backup der
   Instanzdatenbank. Bewahre Schlüssel und Wiederherstellungszugänge getrennt
   vom Datenbank-Backup auf. Secrets und Datenbank-Dumps gehören nie in Git.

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

## Deployment-Ziel vorbereiten

1. **Getrennte Hosts (empfohlen):** Lege zuerst das vorgesehene Builder-Team an und wechsle
   dorthin. Registriere dort den Deployment-Host per SSH gemäß
   [Add a server](https://coolify.io/docs/core/infrastructure/servers/add-server).
   Prüfe den SSH-Zugriff vom Verwaltungsserver aus und validiere den Host in Coolify.
   **⚠️ Prüfen:** Die Validierung kann Software installieren oder Docker neu
   starten. Nutze einen frischen Host oder kläre vorher die Folgen für laufende Apps.
2. **Ein Host (Alternative):** Nutze als Admin im Standardteam `localhost`. Prüfe,
   dass Coolify den Host per SSH erreicht und dass er für Deployments validiert ist.
3. **⚠️ Prüfen (beide Wege):** Das Ziel muss **Apps bereitstellen** können und darf nicht **Builds only** sein.
   App-DNS zeigt auf den Deployment-Host, Dashboard-DNS auf den Verwaltungsserver
   (bei nur einem Host ist das derselbe Rechner).

## Vor dem nächsten Schritt

- [ ] Das Dashboard ist unter `https://coolify.example.com` mit einem gültigen Zertifikat erreichbar.
- [ ] Verschlüsselte externe Backups für Coolifys Datenbank und App-Daten sind
  eingeplant. Die passende `.env` und Wiederherstellungszugänge liegen getrennt.
  Ein Konfigurations-Repository ist kein Backup. [Teste die Wiederherstellung aus dem externen Speicher](05-operations.md#backups).
- [ ] Dein Admin-Konto ist mit einem starken Passwort geschützt (und mit 2FA, falls deine Version das unterstützt).

Weiter: [DNS für Apps](02-dns.md)
