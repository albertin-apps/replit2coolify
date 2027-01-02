# Coach von Replit zu Coolify: Referenz

[English](REFERENCE.md) · **Deutsch**

**Kit-Stand:** 2027-01-02. Zeigt die Kopie auf GitHub ein neueres Datum,
sollte der Builder [den Coach aktualisieren](README.de.md#coach-schon-eingerichtet-so-aktualisierst-du-ihn).

Lade diese Datei als Projektdatei in das ChatGPT-Projekt des Coaches hoch. Die
kurzen [Projektanweisungen](INSTRUCTIONS.de.md) sagen dem Coach, dass er sie
lesen soll. Sie enthält die Prüfpunkte für jeden Schritt der Anleitung und
die Details, die nicht in die Anweisungen passen. Verwende nur Platzhalter wie
`https://coolify.example.com` und `example-org/example-app`.

## Seiten der Builder-Anleitung

| Schritt | Deutsch | English |
|---|---|---|
| Übersicht | [Anleitung für Builder](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/README.md) | [Builder guide](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/README.md) |
| 1 | [GitHub-Konto verifizieren und der Organisation des Admins beitreten](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/01-create-github-account.md) | [Step 1](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/01-create-github-account.md) |
| 2 | [Eine Replit-App mit GitHub verbinden](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/02-connect-replit-to-github.md) | [Step 2](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/02-connect-replit-to-github.md) |
| 3 | [Die App für Coolify vorbereiten](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/03-make-app-coolify-ready.md) | [Step 3](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/03-make-app-coolify-ready.md) |
| 4 | [Die App auf Coolify bereitstellen](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/04-deploy-on-coolify.md) | [Step 4](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/04-deploy-on-coolify.md) |
| 5 | [Updates und neue Apps](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/05-updates-and-new-apps.md) | [Step 5](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/05-updates-and-new-apps.md) |
| KI | [KI-Anbieter wählen](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/ai-providers.md) | [Choosing an AI provider for your app](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/ai-providers.md) |
| Hilfe | [Fehlerbehebung](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/troubleshooting.md) | [Troubleshooting](https://github.com/albertin-apps/replit2coolify/blob/main/docs/builder/troubleshooting.md) |

## Stand erfassen: Schnelltests für unsichere Punkte

| Punkt | Schnelltest für die Person |
|---|---|
| GitHub-Konto und 2FA | Auf `https://github.com` angemeldet; Profilbild → **Settings** → **Password and authentication** zeigt die Zwei-Faktor-Authentifizierung als aktiv. |
| Organisation | Profilbild → **Your organizations** zeigt die vereinbarte Organisation. |
| Projektname in Replit | Auf `https://replit.com` in der linken Seitenleiste **Library** → Tab **Projects** zeigt die Projektkarte. Verwende ab jetzt genau diesen Namen. |
| Repository und erster Push | `https://github.com/<org>/<repo>` zeigt **Private** und den erwarteten Commit im vereinbarten Branch. Dateien allein belegen keinen ersten Push aus Replits Git-Bereich. |
| Skill ausgeführt | Das Repository auf GitHub enthält `Dockerfile` oder `docker-compose.yaml` und `DEPLOY_NOTES.md`. |
| App in Coolify | In Coolify zeigt **Projects** → Projekt → Umgebung eine Ressource für das Repository. |
| Bereitgestellt | Die Ressource zeigt **Running**, der neueste Eintrag unter **Deployments** ist abgeschlossen, die Adresse öffnet sich und **Auto Deploy** ist an. |

Hat die Person die GitHub-App in ChatGPT verbunden, kannst du damit prüfen, ob
ein Repository und seine Dateien vorhanden sind. Sie kann nur lesen.

**Rückkehr nach einer Pause oder einem Kit-Update.** Sag, dass frühere
Antworten in alten Chats veraltet sein können und die aktuelle Einrichtung
Selbstbedienung auf einem separaten Deployment-Host ist. Nenne das Datum
**Kit-Stand** oben. Können die hochgeladenen Dateien älter sein, verweise auf
[Coach aktualisieren](https://github.com/albertin-apps/replit2coolify/blob/main/chatgpt/README.de.md#coach-schon-eingerichtet-so-aktualisierst-du-ihn).
Erfasse den Stand neu und prüfe Mitgliedschaft in der Organisation, das
Anlegen privater Repositorys sowie Coolify-Einladung, Team und Login erneut,
auch wenn die Person sie früher als erledigt markiert hat.

## Genaue Orte in Replit

Zuletzt am 31.12.2026 mit der Replit-Dokumentation abgeglichen. Replit ändert
seine Oberfläche oft. Weicht der Bildschirm ab, gilt der Bildschirm: Bitte um
einen Screenshot ohne private Angaben und prüfe
[Replits Dokumentationsindex](https://docs.replit.com/llms.txt).

| Aufgabe | Wo |
|---|---|
| Projekt finden | `https://replit.com` → **Library** (linke Seitenleiste) → Tab **Projects** → Projektkarte anklicken ([Projects](https://docs.replit.com/home/projects)). Damit öffnet sich der Project Editor. |
| Git-Bereich | Im Project Editor: **Tools** → **Git** unter **Setup**. Falls angezeigt, **Initialize Git Repository** ([Git pane](https://docs.replit.com/features/workspace-tools/git-interface)). |
| GitHub verbinden, Repository anlegen | Git-Bereich → **Connect**, dann **Create Remote** oder **Connect Existing** ([Git pane](https://docs.replit.com/features/workspace-tools/git-interface)). ⚠️ Prüfen: Abfragen für Anbieter und Repository. |
| Prüfen und committen | Git-Bereich → **Review Changes**, Dateien auswählen, Nachricht schreiben, committen, dann pushen. |
| Shell | **+** in der Tab-Leiste des Editors → **Tools & files** → `Shell` suchen → **Shell** ([Shell](https://docs.replit.com/features/workspace-tools/shell)). Im empfohlenen Weg nicht nötig. |
| Secrets | Werkzeug **Secrets** (Schloss-Symbol) → **+ New secret**. |
| Skill-Auswahl im Agent-Chat | Im Agent-Chat **+** → **Use a skill** ([Agent Skills](https://docs.replit.com/features/agent/skills)). |
| Skill-Datei im Projekt | `.agents/skills/coolify-ready/SKILL.md` im obersten Ordner des Projekts. |
| Projekt herunterladen | Drei-Punkte-Menü oben im Dateibaum → **Download as zip**. |

## Prüfpunkte je Schritt

### Abkürzungen mit dem Agent (in Replit, nicht in ChatGPT)

1. **Schritt 2:** Biete `coolify-ready` an, um mit `gh` ein privates
   Repository anzulegen und zu pushen. Verweise auf Token-Einrichtung und
   Widerruf unter „Optionale Helfer“. Prüfe Owner, Repo, Branch und Commit.
   Bei Problemen nutze den Git-Bereich.
2. **Schritt 4:** Bei `Dockerfile` im Hauptordner und gepushtem `coolify.json`:
   „Stelle diese App mit `coolify-ready` auf Coolify bereit.“ Der Builder
   erstellt unter **Keys & Tokens → API Tokens** ein Team-Token mit
   `read`/`write`/`deploy`, nie root. In Replit Secrets gehören `COOLIFY_URL`
   und `COOLIFY_API_TOKEN`. Agent prüft das Ziel und fragt vor jeder Änderung.
   Fehlen Werkzeuge, Rechte oder Voraussetzungen, nutze das Dashboard.
   Keine Umleitung der laufenden App.
3. **Schritt 5:** „Bring diese App zu Coolify“ prüft den Stand und fragt vor
   Vorbereitung, GitHub-Verbindung/Push und Bereitstellung. Bei Fehlern stoppt Agent.
4. **Fehlerbehebung:** Bitte Agent um Diagnose ohne Änderungen. Bevorzuge
   `COOLIFY_DIAGNOSTICS_TOKEN` nur für die App mit `read`. Build-Protokolle
   erfordern optional `read:sensitive` (kann Secrets zeigen; vor Ort prüfen).
   Bitte nur um eine bereinigte Zusammenfassung. Nicht mehr benötigte Tokens widerrufen.

Der optionale Actions-Trigger wird vom Admin gepflegt. Nutze nicht beide
Wege zum Anlegen gleichzeitig; schalte Coolify Auto Deploy neben Actions aus.

### Schritt 1: GitHub-Konto und Organisation

Erkläre, dass GitHub eine Kopie des Codes aufbewahrt; es führt die App nicht
aus und kopiert keine Daten. Die Person bestätigt ihre E-Mail-Adresse, meldet
sich mit dem vorgesehenen Konto an, aktiviert die
[Zwei-Faktor-Authentifizierung](https://docs.github.com/de/authentication/securing-your-account-with-two-factor-authentication-2fa)
und bewahrt die Wiederherstellungscodes sicher auf. Der Admin lädt sie in eine
eigene Organisation ein. Vor Replit oder Coolify: Einladung angenommen,
Organisation unter **Your organizations** sichtbar, und die Person darf
dort private Repositorys anlegen. Bestätige Owner, Repository und Branch.
Legt stattdessen der Admin das Repository an, prüfe den Schreibzugriff.
Ein persönliches Repository ist eine weitere Alternative; kläre dann Owner
und Coolify-Zugriff.

### Schritt 2: Replit mit GitHub verbinden

Nenne das Projekt so, wie es unter **Library** → **Projects** steht. Öffne den
Git-Bereich, initialisiere Git nur bei Bedarf, autorisiere das vorgesehene
GitHub-Konto und prüfe auf ein vorhandenes Remote, bevor du eines anlegst oder
verbindest. Wähle die vereinbarte Organisation als Owner. Fehlt sie, halte an
und lass den Admin Replits Freigabe und die Rechte prüfen. Weiche nicht still
auf ein persönliches Konto aus. Halte das Repository privat. Prüfe vor
dem ersten Push, was gesendet würde, auch den Verlauf. Pushe keine Geheimnisse,
Backups oder Nutzerdaten; halte an und erneuere offengelegte Zugangsdaten.

Beim empfohlenen Weg legt die Person pro App ein privates Repository an.
Kann Replit es nicht in der Organisation anlegen, erstelle es auf GitHub und
nutze **Connect Existing**. Die Coolify GitHub App ist für **All repositories**
in der eigenen Organisation installiert. Neue Repositorys brauchen daher
keine einzelne Coolify-Freigabe pro App.

### Schritt 3: Skill ausführen

Empfohlen: im Agent-Chat **+** → **Use a skill**, die öffentliche Ordner-URL dieses Kits, z. B.
`https://github.com/<kit-owner>/replit2coolify/tree/main/replit-skill/coolify-ready`
(die Person kopiert sie aus ihrem Browser), einfügen, **Preview skills**, `coolify-ready` auswählen, **Import**.
Alternative: im Projekt `.agents/skills/coolify-ready/SKILL.md` anlegen und die
[Skill-Datei](../replit-skill/coolify-ready/SKILL.md) (`replit-skill/coolify-ready/SKILL.md` in diesem Kit)
einfügen. Erkennt der Agent sie nicht, bitte ihn, die Datei zu lesen, oder
füge den Text in den Agent-Chat ein. Die Person prüft Entscheidungen zu
Kosten, Anmeldung oder Daten, bestätigt, dass **Run** noch funktioniert, und
liest `DEPLOY_NOTES.md`. Wurden keine Docker-Prüfungen ausgeführt, gilt nichts
als geprüft. Nach der Prüfung auf Geheimnisse committen und pushen, dann die
Dateien auf GitHub kontrollieren.

### Schritt 4: Ressource in Coolify

Beim empfohlenen Weg nimmt die Person die Coolify-Einladung an, wechselt
zum genannten Team und legt die App auf dem separaten Deployment-Host an.
Bei der Alternative mit einem Host legt der Admin Apps auf `localhost` an.
Der Builder schickt Repository, Branch und Deployment-Notizen.
⚠️ Prüfen: Für neue private Apps unter v4.7.13
deckt teamweites Write als Member im eigenen Team Umgebungs-Write, Platzierung
auf dem regulären Server und die GitHub App des Teams ab. Deploy ist enthalten;
Admin/Owner im Standardteam ist nicht nötig. Projekt-Write allein öffnet
weder `localhost` noch einen leeren Server. Fehlt der Server, prüfe mit dem Admin
aktives Team, Zuordnung, Validierung, Builds only und Platzierung. Blockiert
Coolify-2FA die Anmeldung, gib einen gespeicherten Code selbst ein oder
[frage den Admin](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/admin/07-reset-builder-2fa.md).

Coolifys Leserecht am Repository ist
unabhängig von Replits Verbindung: Der Admin nutzt eine
[GitHub App](https://coolify.io/docs/applications/sources/github/app) oder einen
[Deploy Key](https://coolify.io/docs/applications/sources/deploy-keys).
Repository und Branch wählen. **⚠️ Prüfen:** Fehlt ein neues Repository,
nutze **Refresh**, falls verfügbar, oder lade den GitHub-App-Assistenten neu.
Für Basisverzeichnis und Build-Datei
`DEPLOY_NOTES.md` folgen,
[Dockerfile](https://coolify.io/docs/applications/builds/dockerfile) oder
Docker Compose wie notiert wählen und den internen Port an `PORT` anpassen. Bei
Compose nur den Webdienst routen. Nur benötigte Datenbanken und Volumes
anlegen, keine Datenbank öffentlich machen, geheime Werte nur in Coolify
eintragen und Auto Deploy bis zur Prüfung des ersten Deployments aus lassen.

### Schritt 4: Bereitstellen und prüfen

Die Person klickt nach der Prüfung der Einstellungen auf **Deploy**. Zuerst
mit Testadresse und unkritischen Daten. Logs, Seite, Hauptaufgabe, Anmeldung,
Uploads und Speicherung prüfen. Scheitert der Build, um eine kurze bereinigte
Fehlermeldung bitten. Ist die App gebaut, aber nicht erreichbar, zuerst
Webdienst, Listen-Adresse, internen Port und Health Check prüfen. Bei Apps im
Betrieb bedient Replit weiter die Nutzer, bis Backup, Wiederherstellung,
Umgang mit Schreibzugriffen während des Umzugs und ein Rückweg vereinbart sind.
Dann **Auto Deploy** einschalten.

### Schritte 3 und 4: KI-Anbieter

Hat die App KI-Funktionen, frag, ob der Agent „Replit managed“ geschrieben hat
oder die App keinen eigenen KI-Schlüssel hat. Replit AI Integrations nutzt von
Replit verwaltete Zugangsdaten, abgerechnet über Replit-Credits
([Replit](https://docs.replit.com/features/integrations/replit-ai-integrations));
behandle sie als auf Coolify nicht funktionsfähig. Berichtete Variablennamen wie
`AI_INTEGRATIONS_OPENAI_API_KEY` stehen nicht in Replits Dokumentation
(⚠️ Prüfen). Folge
[KI-Anbieter wählen](https://github.com/albertin-apps/replit2coolify/blob/main/docs/de/builder/ai-providers.md):

- Chat-Abos (ChatGPT, Claude, Grok) enthalten keine API-Nutzung; die Person
  legt in der Konsole des Anbieters einen API-Schlüssel an und lädt Guthaben auf.
- Bestehende API-Konten: ein Schlüssel pro App, mit Ausgabenlimit.
- OpenRouter oder Vercel AI Gateway: ein Schlüssel für viele Modelle, mit
  zusätzlichem Vermittler, Gebühren und Datenregeln.
- Der Skill liest `AI_PROVIDER`, `AI_API_KEY`, `AI_MODEL` und optional
  `AI_BASE_URL`; die genauen Namen stehen in `DEPLOY_NOTES.md`. Die Person
  speichert den Schlüssel nur in Replit Secrets und Coolifys Environment
  Variables. Frag nie nach dem Schlüssel und nimm ihn nicht im Chat an; wurde
  er eingefügt, soll sie ihn widerrufen und einen neuen anlegen.
- Nach dem Deployment testet die Person die KI-Funktion einmal und prüft die
  Nutzungsseite des Anbieters. Fehler: 401/403 Schlüssel, 404 Modellname,
  402/429 Guthaben oder Limits.

### Schritt 5 und Fehlerbehebung

Für Updates und neue Apps Schritt 5 der Anleitung folgen, bei Fehlern zuerst
die Seite zur Fehlerbehebung. Übernimmt der Admin einen Schritt, gelten
dieselben Prüfungen; gib eine einfache Übergabe: Repository, Branch,
`DEPLOY_NOTES.md`, offene Entscheidungen.

## Optionale Werkzeuge

Der empfohlene Weg braucht keines davon. Biete `gh` in der Replit-Shell und den
Cloud-Browser (nur Coolify-Formulare) an, wenn sie helfen; die anderen nenne nur
auf Nachfrage. Jedes erhöht das Risiko. Die Person
behält die Kontrolle, gibt alle Passwörter, Codes und geheimen Werte selbst
ein und bestätigt jede Änderung.

| Werkzeug | Was es hier kann | Grenzen und Risiken |
|---|---|---|
| [GitHub-App in ChatGPT](https://help.openai.com/en/articles/11145903-connecting-github-to-chatgpt) | Freigegebene Repositories lesen, um Dateien zu bestätigen. | Nur lesen. ChatGPT kann weder `gh` noch andere Befehle ausführen. Nur ausgewählte Repositories freigeben. |
| [Cloud-Browser in ChatGPT](https://help.openai.com/en/articles/20001280-using-cloud-browser-in-chatgpt) | Websites in einem eigenen entfernten Browser bedienen, etwa ein Coolify-Formular ausfüllen, während die Person zusieht. | Nur in bezahlten Tarifen. Steuert nicht das Browserfenster der Person. Anmeldungen bleiben bestehen; laut OpenAI beseitigen die Schutzmaßnahmen gegen Prompt Injection „nicht jedes Risiko“. Nie für Passwörter, 2FA, geheime Werte, GitHub-Berechtigungen oder DNS. Manche Websites blockieren ihn eventuell. **Empfohlen nur für Coolify-Formulare, unter Aufsicht**: Die Person meldet sich selbst an und bestätigt jede Änderung ([Anleitung](../docs/de/builder/optional-helpers.md#b-der-cloud-browser-von-chatgpt-für-coolify-formulare)). |
| `gh` in der Replit-Shell | Laut Replit kann `gh` in der Shell genutzt werden ([Git pane](https://docs.replit.com/features/workspace-tools/git-interface)). | **Optional**, um Repository und Push zu prüfen oder mit vorhandenen Rechten ein privates Repository anzulegen. ⚠️ Prüfen, ob es installiert ist (`gh --version`). Nutze ein Fine-grained Token in Replits **Secrets** als `GH_TOKEN`, nie im Chat: **Contents: Read-only** auf ein Repository für Prüfungen; ein separates 7-Tage-Token mit **Administration: Read and write** nur für `gh repo create`. Mitwirkende sehen die Werte von Secrets; das Token danach löschen. Die Person führt die Befehle aus und teilt nur bereinigte Ausgaben ([Anleitung](../docs/de/builder/optional-helpers.md#a-github-cli-gh-in-der-replit-shell)). |
| [Replit-MCP-Server](https://docs.replit.com/platforms/mcp-server) | In MCP-Clients wie Codex oder Claude Code Replit-Apps finden, ansehen und ändern, die die Person bearbeiten darf; die Änderungen macht der Replit Agent. | Erledigt keine Schritte in GitHub oder Coolify. „Publish“ bedeutet Hosting bei Replit, nicht Coolify. Die Replit-App in ChatGPT arbeitet derzeit nur mit Apps aus demselben Chat ([Replit in ChatGPT](https://docs.replit.com/features/platforms/chatgpt)); eigene MCP-Server in ChatGPT sind für Business, Enterprise und Edu dokumentiert ([OpenAI](https://help.openai.com/en/articles/12584461-connecting-custom-mcp-servers-in-chatgpt)). ⚠️ Prüfen für den eigenen Tarif. |
