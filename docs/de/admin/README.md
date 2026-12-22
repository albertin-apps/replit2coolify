# Admin-Anleitung: Coolify einmalig einrichten

[English](../../admin/README.md) · [Übersicht zum Kit](../../../README.de.md)

Dieser Teil des Kits richtet sich an den **Admin**, also an die Person, die den
Coolify-Server betreibt. Für den **Builder**, der die Apps in Replit erstellt,
gibt es eine eigene [Builder-Anleitung](../builder/README.md).

Beginne mit GitHub in Schritt 0, bevor du den Server einrichtest oder Replit
verbindest. Die folgende Einrichtung erledigst du **einmal**. Jede neue App
muss trotzdem in Coolify angelegt werden. Nach dem ersten Deployment sieht der
Alltag so aus: Der Builder arbeitet in Replit und pusht zu GitHub. Wenn
**Auto deploy** aktiviert ist, stellt Coolify die App erneut bereit.

> **Nur Platzhalter.** Diese Anleitung verwendet `coolify.example.com` für das
> Dashboard und `*.apps.example.com` für Apps. Ersetze sie durch deine eigene
> Domain und committe keine echten Hostnamen, IP-Adressen oder Tokens in einen
> öffentlichen Fork dieses Repositorys.

## Wer macht was?

| Aufgabe | Admin | Builder |
|---|---|---|
| GitHub-Organisation vorbereiten und vereinbaren, wer private Repositorys anlegt | ✅ | ✅ (Einladung annehmen und Zugriff bestätigen) |
| Server vorbereiten und Coolify installieren | ✅ | |
| Domain, DNS und HTTPS einrichten | ✅ | |
| Coolify mit GitHub verbinden (GitHub App) | ✅ | |
| Persönliches GitHub-Konto erstellen | bei Bedarf helfen | ✅ ([Builder-Schritt 1](../builder/01-create-github-account.md)) |
| Replit-App für Coolify vorbereiten und zu GitHub pushen | | ✅ (mit dem [Replit-Skill](../../../replit-skill/README.de.md)) |
| Jede neue App in Coolify anlegen | ✅ | ✅ nach Einladung; siehe [Builder-Zugriff](04-builder-access.md) |
| App nach Änderungen erneut bereitstellen | automatisch, wenn aktiviert | in den konfigurierten Branch auf GitHub pushen |

## Checkliste

0. [GitHub-Organisation und Übergabe an den Builder](00-github-organization.md): Repository-Eigentümer festlegen, Zugriff des Builders prüfen und mitteilen, wer Repositorys anlegt.
1. [Server und Coolify-Installation](01-server-and-coolify.md): Voraussetzungen, Installation, Dashboard-Domain und HTTPS.
2. [DNS für Apps](02-dns.md): Wildcard (empfohlen) oder ein Eintrag pro App.
3. [GitHub App und Repository-Zugriff](03-github-app.md): alle Repositorys, ausgewählte Repositorys oder eine gemeinsame GitHub-Organisation.
4. [Builder-Zugriff](04-builder-access.md): den Builder zu Coolify einladen oder Coolify nur als Admin nutzen.
5. [Betrieb](05-operations.md): Ressourcenlimits, Backups, Updates.
6. *(Optional, für Fortgeschrittene)* [Neue Apps mit der Coolify-API anlegen](06-api-automation.md).

## Wie diese Anleitung geprüft wurde

Die Anleitung wurde im Dezember 2026 mit der offiziellen Coolify-Dokumentation
(<https://coolify.io/docs>) abgeglichen. Coolify ändert sich schnell; insbesondere
Menüs können je nach Version anders heißen oder an einer anderen Stelle stehen.
Wenn du den Hinweis **⚠️ Prüfen** siehst, lies zuerst die verlinkte offizielle
Dokumentation. Korrekturen sind willkommen.

Verwendete offizielle Dokumentation:

- Selbst gehostete Installation: <https://coolify.io/docs/start-with-self-hosted>
- Domains und Wildcard-Domains: <https://coolify.io/docs/core/networking/domains>
- GitHub App als Quelle: <https://coolify.io/docs/applications/sources/github/app>
- Teamrollen und Berechtigungen: <https://coolify.io/docs/core/team/roles-and-permissions>
- API: App aus einem privaten Repository per GitHub App erstellen: <https://coolify.io/docs/api/endpoints/applications/create-private-github-app-application>
