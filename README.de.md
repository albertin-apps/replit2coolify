# replit2coolify

[English](README.md) · **Deutsch**

Mit diesem Kit bringst du Apps von **Replit** auf einen eigenen **Coolify**-Server.
Neue Apps kannst du später auf demselben Weg veröffentlichen. Die Anleitung richtet
sich an Menschen **ohne Programmiererfahrung**, die mit einem Admin zusammenarbeiten.

Coolify ist eine quelloffene Alternative zu Plattformen wie Heroku, Netlify oder
Vercel. Es läuft auf eurem eigenen Server und macht aus einem GitHub-Repository
eine erreichbare Website mit HTTPS.

## Hier starten: zuerst GitHub einrichten

Für den empfohlenen automatisierten Ablauf klärt ihr die folgenden Punkte, bevor
ihr mit der Einrichtung von Replit oder Coolify beginnt:

1. **Builder (du erstellst die Apps):** [Erstelle oder prüfe dein persönliches
   GitHub-Konto](docs/de/builder/01-create-github-account.md), sichere es mit
   Zwei-Faktor-Authentifizierung und gib dem Admin deinen GitHub-Benutzernamen.
   Optional, empfohlen: [Richte gleichzeitig den ChatGPT-Coach ein](chatgpt/README.de.md),
   damit er dich durch diesen und alle weiteren Builder-Schritte begleitet.
2. **Admin (du betreibst den Server):** [Erstelle oder nutze eine eigene
   GitHub-Organisation](docs/de/admin/00-github-organization.md) für die Apps und
   lade den Builder als Mitglied ein. Prüfe, ob er dort private Repositorys erstellen
   darf. Falls nicht, lege das private Repository an und gib ihm Schreibzugriff.
3. **Gemeinsam:** Der Builder nimmt die Einladung an und prüft, ob die Organisation
   unter **Your organizations** erscheint. Legt fest, wem die Repositorys gehören
   und wer sie anlegt. Hat der Admin das Repository bereits erstellt, prüft ihr,
   ob der Builder es mit dem vorgesehenen Konto öffnen kann und Schreibzugriff hat.

Eine Organisation ist Voraussetzung **für diesen empfohlenen Weg**, nicht für jedes
Deployment. Wenn ihr ein persönliches Repository nutzt, klärt vorher, wem es gehört
und wie Coolify darauf zugreifen soll. Siehe
[Optionen für persönliche Repositorys](docs/de/alternatives.md#optionen-für-persönliche-repositorys).

## Welche Rolle hast du?

| Rolle | Deine Aufgaben | Einstieg |
|---|---|---|
| **Builder:** Du erstellst Apps in Replit, auch ohne Programmiererfahrung. | GitHub-Konto einrichten und der Organisation beitreten, Replit mit GitHub verbinden, Apps vom Replit Agent vorbereiten lassen und Änderungen an GitHub senden. | [Anleitung für Builder](docs/de/builder/README.md) |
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
2. **GitHub:** Du sendest den Code an ein GitHub-Repository. So hast du eine Kopie des
   Codes samt Versionsverlauf, und Coolify weiß, wo es den Code findet.
3. **Coolify:** Jemand legt jede App einmalig in Coolify an und prüft das erste
   Deployment. Ist die automatische Bereitstellung aktiviert, stellt Coolify die App
   bei Änderungen am eingestellten Branch erneut bereit.

## Was im Kit steckt

| Teil | Inhalt |
|---|---|
| [Builder-Anleitung](docs/de/builder/README.md) | Schritt für Schritt: GitHub-Konto, Replit mit GitHub verbinden, Skill nutzen, in Coolify bereitstellen, Fehler beheben und Begriffe nachschlagen. |
| [Replit-Skill](replit-skill/README.de.md) | Anleitung für den Replit Agent, damit deine App auch in Coolify läuft. |
| [ChatGPT-Coach](chatgpt/README.de.md) | Kurze Anweisungen zum Kopieren und eine Referenzdatei, mit denen dich ein ChatGPT-Projekt Schritt für Schritt durch die Builder-Anleitung begleitet und erledigte Schritte überspringt. |
| [Admin-Anleitung](docs/de/admin/README.md) | Einmalige Einrichtung von Coolify sowie optionale Automatisierung per API. |
| [Alternativen](docs/de/alternatives.md) | Andere Wege mit ihren Vor- und Nachteilen. |

## Schnellstart

1. **Builder und Admin:** Schließt zuerst die [GitHub-Einrichtung](#hier-starten-zuerst-github-einrichten) oben ab.
2. **Admin:** Folge der restlichen [Admin-Anleitung](docs/de/admin/README.md), um
   Coolify einzurichten. [Wähle vor Kauf oder Installation den Serveraufbau](docs/de/admin/01-server-and-coolify.md#vor-dem-kauf-oder-der-installation-entscheiden):
   einen Host, auf dem der Admin jede App anlegt, oder getrennte Verwaltungs-
   und Deployment-Hosts, auf denen berechtigte Builder Apps anlegen können.
   Richte dann DNS ein, installiere die GitHub App im Deployment-Team und teste den Zugriff.
3. **Builder:** [Verbinde Replit mit dem vereinbarten GitHub-Konto oder der Organisation](docs/de/builder/02-connect-replit-to-github.md),
   installiere den [Replit-Skill](replit-skill/README.de.md), lass deine App vom Agent
   vorbereiten und sende sie dann an GitHub.
4. **Wer beim gewählten Weg Apps anlegt:** Lege die App in Coolify an, prüfe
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
