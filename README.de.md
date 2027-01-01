# replit2coolify

[English](README.md) · **Deutsch**

Mit diesem Kit bringst du Apps von **Replit** auf einen eigenen **Coolify**-Server.
Neue Apps kannst du später auf demselben Weg veröffentlichen. Die Anleitung richtet
sich an Menschen **ohne Programmiererfahrung**, die mit einem Admin zusammenarbeiten.

Coolify ist eine quelloffene Alternative zu Plattformen wie Heroku, Netlify oder
Vercel. Es läuft auf eurem eigenen Server und macht aus einem GitHub-Repository
eine erreichbare Website mit HTTPS.

## Hier starten: zuerst GitHub einrichten

**Empfohlen: Der Builder legt Repositorys und Apps selbst an.** Der Admin
richtet Coolify auf einem Verwaltungsserver ein und registriert einen separaten
Deployment-Host. Danach kann der Builder private Repositorys anlegen und neue
Apps bereitstellen, ohne dass der Admin jede App freigibt.
Wenn der Builder nur Änderungen pushen soll, ist
[ein Host mit App-Einrichtung durch den Admin](docs/de/admin/01-server-and-coolify.md#vor-dem-kauf-oder-der-installation-entscheiden)
eine Alternative.

Klärt diese Punkte auf GitHub, bevor ihr Replit oder Coolify einrichtet:

1. **Builder (du erstellst die Apps):** [Erstelle oder prüfe dein persönliches
   GitHub-Konto](docs/de/builder/01-create-github-account.md), sichere es mit
   Zwei-Faktor-Authentifizierung und gib dem Admin deinen GitHub-Benutzernamen.
   Optional, empfohlen: [Richte gleichzeitig den ChatGPT-Coach ein](chatgpt/README.de.md),
   damit er dich durch diesen und alle weiteren Builder-Schritte begleitet.
2. **Admin (du betreibst den Server):** [Erstelle oder nutze eine eigene
   GitHub-Organisation](docs/de/admin/00-github-organization.md) für die Apps und
   lade den Builder als Mitglied ein. Erlaube Mitgliedern, private Repositorys
   anzulegen. Installiere beim Verbinden von Coolify dessen GitHub App für
   **All repositories** in dieser eigenen Organisation.
3. **Gemeinsam:** Der Builder nimmt die Einladung an und prüft, ob die Organisation
   unter **Your organizations** erscheint. Prüft, dass der Builder beim Anlegen
   eines privaten Repositorys die Organisation als **Owner** wählen kann.
   Falls stattdessen der Admin die Repositorys anlegt, prüft den Schreibzugriff
   auf das zugewiesene Repository.

Eine Organisation ist Voraussetzung **für diesen empfohlenen Weg**, nicht für jedes
Deployment. Wenn ihr ein persönliches Repository nutzt, klärt vorher, wem es gehört
und wie Coolify darauf zugreifen soll. Siehe
[Optionen für persönliche Repositorys](docs/de/alternatives.md#optionen-für-persönliche-repositorys).

## Welche Rolle hast du?

| Rolle | Deine Aufgaben | Einstieg |
|---|---|---|
| **Builder:** Du erstellst Apps in Replit, auch ohne Programmiererfahrung. | Private Repositorys anlegen, Apps vom Replit Agent vorbereiten lassen, in Coolify bereitstellen und Änderungen pushen. | [Anleitung für Builder](docs/de/builder/README.md) |
| **Admin:** Du betreibst den Coolify-Server. | GitHub-Organisation und Zugriff einrichten, Coolify installieren, Domains und HTTPS konfigurieren und Coolify mit GitHub verbinden. | [Anleitung für Admins](docs/de/admin/README.md) |

## So funktioniert es

```mermaid
flowchart LR
    R["Replit<br/>(App erstellen)"] -->|Code senden| G["GitHub<br/>(Code speichern)"]
    G -->|"bei aktivierter Automatik löst ein Push ein Deployment aus"| C["Coolify<br/>(euer Server)"]
    C --> W["Erreichbare Website<br/>myapp.apps.example.com"]
```

1. **Replit:** Du erstellst deine App wie gewohnt. Eine Anleitung für den Replit Agent,
   ein sogenannter **Skill**, passt die App so an, dass sie auch außerhalb von Replit
   läuft: mit passendem Port, Umgebungsvariablen und ohne Zugangsdaten im Code.
2. **GitHub:** Das private Repository enthält Code und Versionsverlauf, keine App-Daten.
3. **Coolify:** Der Builder legt die App an und prüft das erste
   Deployment. Ist die automatische Bereitstellung aktiviert, stellt Coolify die App
   bei Änderungen am eingestellten Branch erneut bereit.

## Was im Kit steckt

| Teil | Inhalt |
|---|---|
| [Builder-Anleitung](docs/de/builder/README.md) | Schritt für Schritt: GitHub-Konto, Replit mit GitHub verbinden, Skill nutzen, KI-Anbieter wählen, in Coolify bereitstellen, Fehler beheben und Begriffe nachschlagen. |
| [Replit-Skill](replit-skill/README.de.md) | Anleitung für den Replit Agent, damit deine App auch in Coolify läuft. |
| [ChatGPT-Coach](chatgpt/README.de.md) | Kurze Anweisungen zum Kopieren und eine Referenzdatei, mit denen dich ein ChatGPT-Projekt Schritt für Schritt durch die Builder-Anleitung begleitet und erledigte Schritte überspringt. |
| [Admin-Anleitung](docs/de/admin/README.md) | Einmalige Einrichtung von Coolify sowie optionale Automatisierung per API. |
| [Alternativen](docs/de/alternatives.md) | Andere Wege mit ihren Vor- und Nachteilen. |

## Schnellstart

1. **Builder und Admin:** Schließt zuerst die [GitHub-Einrichtung](#hier-starten-zuerst-github-einrichten) oben ab.
2. **Admin:** Folge der restlichen [Admin-Anleitung](docs/de/admin/README.md), um
   Coolify einzurichten. [Wähle vor Kauf oder Installation den Serveraufbau](docs/de/admin/01-server-and-coolify.md#vor-dem-kauf-oder-der-installation-entscheiden):
   getrennte Hosts für selbstständige Builder oder einen Host für Apps, die der
   Admin anlegt. Richte DNS ein, konfiguriere die GitHub-App-Quelle im Team,
   das die Apps bereitstellt, und teste den Repository-Zugriff.
3. **Builder:** [Verbinde Replit mit dem vereinbarten GitHub-Konto oder der Organisation](docs/de/builder/02-connect-replit-to-github.md),
   installiere den [Replit-Skill](replit-skill/README.de.md), lass deine App vom Agent
   vorbereiten und sende sie dann an GitHub.
4. **Builder (bei einem Host: Admin):** Lege die App in Coolify an, prüfe
   das erste Deployment und teste danach Auto Deploy mit einem Push.
5. Du kommst nicht weiter? Frag deinen [ChatGPT-Coach](chatgpt/README.de.md)
   (parallel zum GitHub-Schritt des Builders eingerichtet) oder nutze die
   [Fehlerhilfe](docs/de/builder/troubleshooting.md).

Wenn dieser Weg nicht zu euch passt, seht euch die [Alternativen](docs/de/alternatives.md) an.

## Beispieladressen statt echter Server

Die Beispiele verwenden `coolify.example.com` für das Dashboard und
`*.apps.example.com` für die Apps. Setze eure eigene Domain ein. Wenn du eine
öffentliche Kopie (einen Fork) dieses Repositorys anlegst, speichere dort keine
echten Hostnamen, Server-IP-Adressen oder API-Token.

## Quellen und Hinweise

Als Anregung für den Ablauf Replit → GitHub → Coolify diente der Artikel
[How to Deploy Replit Projects on Vultr using Coolify](https://docs.vultr.com/how-to-deploy-replit-projects-on-vultr-using-coolify).
**Dieses Projekt ist unabhängig von Vultr**, wird von Vultr weder unterstützt noch
gesponsert und setzt Vultr nicht voraus. Coolify kann auf dem Server eines beliebigen
VPS-Anbieters oder zu Hause laufen, solange die Voraussetzungen erfüllt sind.

Das Projekt ist auch unabhängig von Replit, Coolify (coollabs), GitHub und OpenAI.
Funktionen und Menüs können sich ändern. Die Anleitungen nennen den Prüfstand und
verlinken die offizielle Dokumentation.

## Lizenz

Dieses Projekt steht ausschließlich unter der GNU General Public License v3.0
(GPL-3.0-only). Siehe [`LICENSE`](LICENSE).

## Beide Sprachfassungen pflegen

Die englische Fassung ist maßgeblich. Bei Änderungen gilt die
[Regel zur Übersetzungspflege](docs/translations.md#übersetzungspflege).
