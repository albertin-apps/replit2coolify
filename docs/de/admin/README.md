# Admin-Anleitung: Coolify einmalig einrichten

[English](../../admin/README.md) · [Übersicht zum Kit](../../../README.de.md)

Dieser Teil des Kits richtet sich an den **Admin**, also an die Person, die den
Coolify-Server betreibt. Für den **Builder**, der die Apps in Replit erstellt,
gibt es eine eigene [Builder-Anleitung](../builder/README.md).

Beginne mit GitHub in Schritt 0, bevor du den Server einrichtest oder Replit
verbindest. Beim empfohlenen Weg richtest du GitHub und Coolify **einmal** ein.
Danach legt der Builder private Repositorys und Apps auf dem separaten
Deployment-Host selbst an. Nach dem ersten Deployment stellt Coolify die App
bei einem GitHub-Push erneut bereit, wenn **Auto deploy** aktiviert ist.

> **Nur Platzhalter.** Diese Anleitung verwendet `coolify.example.com` für das
> Dashboard und `*.apps.example.com` für Apps. Ersetze sie durch deine eigene
> Domain und committe keine echten Hostnamen, IP-Adressen oder Tokens in einen
> öffentlichen Fork dieses Repositorys.

## Wer macht was?

Kläre vor dem Kauf oder der Installation, ob der Builder Apps anlegen oder nur
aktualisieren soll. Wähle [getrennte Hosts für selbstständige Builder (empfohlen)
oder einen Host mit App-Einrichtung durch den Admin](01-server-and-coolify.md#vor-dem-kauf-oder-der-installation-entscheiden).

| Aufgabe | Admin | Builder |
|---|---|---|
| GitHub-Organisation einrichten und Mitgliedern das Anlegen privater Repositorys erlauben | ✅ | Einladung annehmen und Zugriff bestätigen |
| Verwaltungsserver und Deployment-Host vorbereiten und Coolify installieren | ✅ | |
| Domain, DNS und HTTPS einrichten | ✅ | |
| Die Coolify GitHub App für **All repositories** in der eigenen Organisation installieren | ✅ | |
| Persönliches GitHub-Konto erstellen | bei Bedarf helfen | ✅ ([Builder-Schritt 1](../builder/01-create-github-account.md)) |
| Private App-Repositorys anlegen | Nur falls dafür der Admin zuständig ist | ✅ (empfohlener Weg) |
| Replit-App für Coolify vorbereiten und zu GitHub pushen | | ✅ (mit dem [Replit-Skill](../../../replit-skill/README.de.md)) |
| Jede neue App in Coolify anlegen | Alternative mit einem Host | ✅ (empfohlener Weg) |
| App nach Änderungen erneut bereitstellen | automatisch, wenn aktiviert | in den konfigurierten Branch auf GitHub pushen |

## Checkliste

0. [GitHub-Organisation und Übergabe an den Builder](00-github-organization.md): Anlegen privater Repositorys erlauben und Zugriff des Builders prüfen.
1. [Server und Coolify-Installation](01-server-and-coolify.md): Serveraufbau wählen, installieren, HTTPS einrichten und Deployment-Ziel validieren.
2. [DNS für Apps](02-dns.md): Wildcard (empfohlen) oder ein Eintrag pro App.
3. [GitHub App und Repository-Zugriff](03-github-app.md): für alle Repositorys in der eigenen Organisation installieren.
4. [Builder-Zugriff](04-builder-access.md): selbstständiges Deployment einrichten oder die Alternative mit einem Host wählen; Deployment einer Test-App und Push prüfen.
5. [Betrieb](05-operations.md): Ressourcenlimits, Backups, Updates.
6. *(Optional, für Fortgeschrittene)* [Neue Apps mit der Coolify-API anlegen](06-api-automation.md).
7. *(Kontowiederherstellung)* [2FA für einen Builder zurücksetzen](07-reset-builder-2fa.md), wenn er sich nicht mehr anmelden kann.

## Wie diese Anleitung geprüft wurde

Die Anleitung wurde im Dezember 2026 mit der offiziellen Coolify-Dokumentation
(<https://coolify.io/docs>) abgeglichen. Coolify ändert sich schnell; insbesondere
Menüs können je nach Version anders heißen oder an einer anderen Stelle stehen.
Wenn du den Hinweis **⚠️ Prüfen** siehst, lies zuerst die verlinkte offizielle
Dokumentation. Korrekturen sind willkommen.

- **Quellcode-Prüfung:** Team-, Server- und private Quellrechte in Coolify
  v4.7.13 geprüft, erneut am 31.12.2026. **⚠️ Prüfen** bei anderen Versionen.
- **Live-Test mit Builder, 31.12.2026 (v4.7.13):** Der Builder legte ein privates
  Repository in der Organisation an. Nach Aktualisieren des GitHub-App-Assistenten
  erschien es in der Auswahl. Eine Test-App lief auf einem separaten
  Deployment-Host mit HTTPS. Ein GitHub-Push löste ein neues Deployment aus.
  Die geprüften Änderungen an Instanzeinstellungen und Serververwaltung waren
  dem Builder nicht erlaubt.
- **Noch offen:** erster Push aus dem Replit-Git-Bereich, Vorbereitung mit dem
  Skill, Docker-Build und erstes Deployment der ersten echten App.

Verwendete offizielle Dokumentation:

- Selbst gehostete Installation: <https://coolify.io/docs/start-with-self-hosted>
- Domains und Wildcard-Domains: <https://coolify.io/docs/core/networking/domains>
- GitHub App als Quelle: <https://coolify.io/docs/applications/sources/github/app>
- Teamrollen und Berechtigungen: <https://coolify.io/docs/core/team/roles-and-permissions>
- API: App aus einem privaten Repository per GitHub App erstellen: <https://coolify.io/docs/api/endpoints/applications/create-private-github-app-application>
