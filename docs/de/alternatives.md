# Alternativen für den Ablauf Replit → GitHub → Coolify

[English](../alternatives.md) · **Deutsch**

Hier vergleichen wir verschiedene Wege, Apps von Replit auf einen eigenen
Coolify-Server zu bringen. Der Vergleich richtet sich an **Builder ohne
Programmiererfahrung**. Du kannst mehrere Ansätze kombinieren.

**Empfohlene Kombination:** Der Replit Agent bereitet die App vor. Der Builder
legt ein privates Repository in einer eigenen GitHub-Organisation an und
erstellt die App in Coolify auf einem separaten Deployment-Host. Coolifys
GitHub App deckt **All repositories** in der Organisation ab. Für neue Apps
braucht es keine einzelne Admin-Freigabe. ChatGPT ist ein optionaler Coach.

Die Angaben wurden im Dezember 2026 mit der offiziellen Replit- und
Coolify-Dokumentation abgeglichen. Beide Produkte ändern sich schnell. Prüfe
wichtige Angaben bei Bedarf noch einmal.

## 1. Skill für den Replit Agent

**Was das ist:** Eine Datei namens `SKILL.md` mit Anweisungen für den Replit Agent
(siehe [Replit-Skill](../../replit-skill/README.de.md)). Wenn du den Agenten
bittest, die App für Coolify vorzubereiten, richtet er sie unter anderem auf
`0.0.0.0` und einen einstellbaren Port aus, listet benötigte
Umgebungsvariablen auf und entfernt geheime Werte aus dem Code.

**Was Replit unterstützt:** Ein Skill ist ein Ordner mit einer `SKILL.md` im
Projektverzeichnis `/.agents/skills`. Replit verwendet das offene
Agent-Skills-Format. Du kannst Skills im **Workspace** speichern, damit sie in
allen Projekten zur Verfügung stehen, über eine öffentliche GitHub-URL
importieren oder mit `/skill-name` ausdrücklich aufrufen. Auf Workspace-Ebene
gibt es auch dauerhaft aktive **Custom Instructions**.
Quelle: <https://docs.replit.com/features/agent/skills>.

| Vorteile | Nachteile |
|---|---|
| Du arbeitest weiter in Replit und musst kein neues Werkzeug lernen. | Der Agent kann Fehler machen. Prüfe Änderungen in einem Test-Deployment. |
| Dieselbe Anleitung gilt für bestehende und neue Apps. | Die Agent-Nutzung kostet Replit-Credits. |
| Du kannst den Skill einmalig von einer öffentlichen GitHub-URL in den Workspace importieren. | Funktionen und Menüs können sich je nach Replit-Tarif unterscheiden. |
| Änderungen bleiben im Replit-Projekt und lassen sich wie gewohnt an GitHub senden. | Der Agent meldet sich nie als du an. Er braucht die optionalen Tokens, die du in den Replit-Secrets hinterlegst: ein kurzlebiges GitHub-Token, um das private Repository anzulegen und zu pushen, und ein auf dein Team begrenztes Coolify-Token für die [API-Bereitstellung](builder/04-deploy-on-coolify.md). Ohne sie bleiben diese Schritte manuell. |

**Fazit:** Nutze den Skill für die Änderungen am App-Code. Mit den optionalen Tokens ist er auch der empfohlene Weg zum Pushen und Bereitstellen. Du bestätigst jede Änderung; die manuellen Schritte bleiben der Ausweichweg.

## 2. ChatGPT mit Replit-Integration als Coach

**Was das ist:** ChatGPT kann dich durch die Menüs von GitHub und Coolify führen.
Über die Replit-Integration kann es außerdem Replit-Apps **erstellen, ändern
und prüfen**, auf die es Zugriff hat. Siehe
[ChatGPT-Coach einrichten](../../chatgpt/README.de.md).

**Was funktioniert und was nicht** (laut
<https://docs.replit.com/features/platforms/chatgpt>):

- ChatGPT kann eine Replit-App erstellen, die App im aktuellen Gespräch ändern
  oder ihren Code prüfen, ohne ihn zu ändern.
- **Pro Gespräch gibt es eine Replit-App.** Ein weiterer Auftrag zum Erstellen
  einer App ändert im selben Gespräch die bisherige App. Starte für jede App
  einen eigenen Chat.
- ChatGPT kann nicht für dich in GitHub oder Coolify klicken, sondern nur
  erklären, was du tun kannst.
- **Apps, die du direkt in Replit gebaut hast, kann es nicht öffnen**, ebenso
  wenig Apps aus anderen ChatGPT-Gesprächen (Replits „Current limitations“, geprüft
  am 31.12.2026). Eine darüber erstellte App wird außerdem auf Replit veröffentlicht.
  Für bestehende Apps hilft es daher nicht: Öffne sie in Replit und nutze dort den Skill.

| Vorteile | Nachteile |
|---|---|
| Erklärt technische Schritte in verständlicher Sprache. | ChatGPT und der Replit Agent können sich widersprechen. |
| Kann Fehlermeldungen und Screenshots einordnen. | Nur eine App pro Gespräch. |
| Praktisch, wenn du die Integration schon eingerichtet hast. | Kann veraltete Menüpunkte nennen und trotzdem überzeugend klingen. |

**Fazit:** Nutze den Coach für Fragen. Lass den Replit-Skill die Änderungen
am Code vorbereiten. Wenn du ihn nutzt, richte ihn parallel zu
[Builder-Schritt 1](builder/01-create-github-account.md) ein. Jede
Builder-Seite zeigt dann, wann du ihn fragen kannst
([Builder-Anleitung](builder/README.md#dein-chatgpt-coach-optional-empfohlen)).

## 3. Automatische Bereitstellung mit gemeinsamer GitHub-Organisation

**Was das ist:** Der Admin installiert die GitHub App von Coolify mit
**All repositories** in einer kostenlosen, für diese Apps bestimmten
GitHub-**Organisation**. Schließt zuerst gemeinsam die
[GitHub-Einrichtung](admin/00-github-organization.md) ab. Neue Repositorys
in der Organisation stehen Coolify ohne eigene Freigabe zur Verfügung.
Jede App muss trotzdem einmal in Coolify angelegt werden: durch den Replit Agent
über die API, durch freigeschaltete
[GitHub-Actions-Bereitstellung](admin/06-api-automation.md) oder von Hand im
Dashboard. Wenn die automatische
Bereitstellung aktiviert ist, führt ein Push auf den gewählten Branch zu
einem neuen Deployment. Siehe [Admin-Schritt 3](admin/03-github-app.md).

| Vorteile | Nachteile |
|---|---|
| Keine neue GitHub-Freigabe pro App. | Der Admin muss den Zugriff einmalig einrichten. |
| Im Alltag genügt ein Push über Replits Git-Bereich oder Agent. | Beim Anlegen des Repositorys musst du die Organisation statt deines persönlichen Kontos auswählen. |
| Der Admin kann helfen, ohne deine Anmeldedaten zu benötigen. | Je nach Vorgaben der Organisation muss der Admin Replits OAuth-Zugriff einmal genehmigen. |

**Fazit:** Das ist der empfohlene Weg, wenn ihr regelmäßig neue Apps anlegt.

### Ein Repository pro App

Builder fragen, ob wirklich jede App ein eigenes Repository braucht. In diesem Kit
ja: **ein privates Repository pro App, einmal** angelegt, entweder durch den Replit Agent mit `gh`
([Schnellweg](builder/02-connect-replit-to-github.md#schnellweg-replit-agent-verbindet-und-pusht))
oder im Git-Bereich von Replit
([Builder-Schritt 2](builder/02-connect-replit-to-github.md#3-repository-auf-github-erstellen-oder-verbinden)).
Mit der GitHub App auf **All repositories** gibt es keinen Berechtigungsschritt pro
neuem Repository. Coolifys [Doku zur GitHub App](https://coolify.io/docs/applications/sources/github/app)
beschreibt die Auswahl **All repositories**; ob neue Repositories ohne Aktualisieren
erscheinen, ist ⚠️ zu prüfen. Die App in Coolify anzulegen ist ein eigener Schritt, den der
API-Weg des Agenten oder die Actions-Bereitstellung automatisieren kann.

| Option | Spart | Kostet |
|---|---|---|
| Ein Repository pro App, in Replit angelegt (empfohlen) | Nichts Neues zu lernen; der Git-Bereich verbindet ein Projekt mit einem Repository | Ein kurzer Schritt pro neuer App |
| Admin legt das Repository an, Builder verbindet es | Der Builder spart sich das Formular | Der Builder wartet auf den Admin |
| Admin-Skript, z. B. [`gh repo create example-org/example-app --private`](https://cli.github.com/manual/gh_repo_create) | Einheitliche Namen und Einstellungen | Jemand muss es ausführen und pflegen; Replit muss trotzdem verbunden werden |
| [GitHub-Vorlagen-Repository](https://docs.github.com/de/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template) | Neue Apps starten mit denselben Dateien | Weiterhin ein Repository pro App; passt nicht zu bestehenden Replit-Apps |
| Mehrere Apps in einem Repository (Monorepo) | Weniger Repositories | Coolify braucht pro App ein anderes **Base Directory** ([Coolify GitHub App](https://coolify.io/docs/applications/sources/github/app)), und Replit-Projekte müssten sich ein Repository teilen. Zu umständlich für Nicht-Entwickler |

Weder Replits MCP-Server noch ChatGPT legen das Repository an: Replit dokumentiert
MCP-Werkzeuge für Replit-Apps, nicht für das Anlegen von GitHub-Repositories
([Replit MCP](https://docs.replit.com/platforms/mcp-server)). Der Replit Agent kann es mit
`gh` in der Shell und deinem kurzlebigen Token.

### Optionen für persönliche Repositorys

Coolify setzt keine Organisation voraus. Wenn ihr das persönliche GitHub-Konto
des Builders nutzt, klärt vor dem Verbinden von Replit, wem das Repository
gehört und wie Coolify Zugriff erhält. Privater Code bleibt privat.

Prüfe und sichere das Konto nach [Builder-Schritt 1](builder/01-create-github-account.md),
aber überspringe die Einladung zur Organisation. Wähle beim
[Verbinden von Replit](builder/02-connect-replit-to-github.md) stattdessen den
vereinbarten persönlichen Benutzernamen als **Owner**. Prüfe wie im Hauptablauf
das Repository, den Branch und die Änderungen vor dem Push.

| Zugriffsmethode | Was sich ändert |
|---|---|
| GitHub App, **Only select repositories** | Wer das persönliche Konto besitzt, gibt jedes private Repository einzeln frei. Das begrenzt den Zugriff; nach der Einrichtung sind automatische Deployments per Webhook möglich. |
| GitHub App, **All repositories** | Einzelne Freigaben entfallen, aber die App kann auch andere Repositorys lesen. Wählt das nur, wenn der breitere Zugriff in Ordnung ist. |
| Schreibgeschützter Deploy-Key | Der Admin kann pro Repository Lesezugriff ohne GitHub App einrichten. Der Schlüssel allein löst beim Push kein Deployment aus. |

Siehe [GitHub App und Repository-Zugriff](admin/03-github-app.md) und die
[Coolify-Anleitung zu Deploy-Keys](https://coolify.io/docs/applications/sources/deploy-keys).

## 4. Alternative: Der Admin legt Apps auf einem Host an

Der Builder arbeitet nur in Replit und GitHub. Sobald ein Repository fertig
ist, schickt er dem Admin den Namen. Der Admin legt die App auf `localhost` an,
trägt Domain und geheime Werte ein und schickt den Link zurück. Siehe
[Admin-Schritt 4](admin/04-builder-access.md).

| Vorteile | Nachteile |
|---|---|
| Der Builder muss Coolify nicht bedienen. | Neue Apps warten auf den Admin. |
| Weniger Konten und Berechtigungen. | Geheime Werte müssen sicher an den Admin übergeben werden. |
| Der Admin kann Fehler in der Konfiguration früh erkennen. | Bei vielen neuen Apps entsteht wiederkehrender Aufwand. |

**Fazit:** Wählt diesen Weg nur, wenn es in Ordnung ist, bei jeder neuen App
auf den Admin zu warten. Eine Einladung macht `localhost` nicht für reguläre
Mitglieder verfügbar. Soll der Builder Apps selbst anlegen, wählt vor der
Installation [getrennte Hosts](admin/01-server-and-coolify.md).

## 5. Automatisierung über die Coolify-API

**Empfohlen für geeignete Apps:** Der [Replit Agent ruft die API](builder/04-deploy-on-coolify.md)
aus Replit mit dem Token des Builders auf und fragt vor jeder Änderung.
Das Dashboard bleibt der Ausweichweg. **Optional:** Der Admin kann
Repositorys für [GitHub-Actions-Bereitstellung](admin/06-api-automation.md)
freischalten und pflegt Workflow und Token.

ChatGPT leitet an, ruft Coolify aber nicht auf. Das Kit nutzt keine eigenen
MCP-Connectoren. [Laut OpenAI](https://help.openai.com/en/articles/12584461-developer-mode-and-mcp-apps-in-chatgpt)
gibt es volle Unterstützung für eigenes MCP mit Schreibzugriff in Business-
und Enterprise/Edu-Workspaces, nicht in Pro.

## 6. Warum das Kit GitHub nutzt

Du kannst eine App auch als ZIP herunterladen, Dateien hochladen oder ein
Werkzeug per SSH auf den Server zugreifen lassen. Für diesen Ablauf hat das
Nachteile:

- **Die automatische Bereitstellung in diesem Kit nutzt GitHub.** GitHub
  meldet Coolify einen Push. Ohne Git-Host entfällt dieser Ablauf.
- **GitHub hält eine Kopie des Codes samt Versionsverlauf.** Fällt der
  Server aus, kann Coolify die App anhand des Codes neu bauen. Bei Fehlern
  kannst du auf eine frühere Version zurückgehen.
- **Replit hat GitHub bereits integriert.** Der Replit Agent kann Änderungen
  in einem Commit speichern und per Push senden.
- Beim **manuellen Hochladen** braucht der Builder Zugriff auf SSH oder
  das Dateisystem des Servers, auf dem alle Apps laufen. Das ist riskanter
  und schwieriger zu betreuen.
- Coolify funktioniert auch ohne GitHub, etwa über eine öffentliche Git-URL,
  einen Deploy-Key, einen anderen Git-Host oder ein fertiges Docker-Image.
  Diese Wege erfordern mehr technisches Wissen.

Andere Git-Hosts wie GitLab, Gitea/Forgejo und Bitbucket funktionieren ebenfalls
mit Coolify. Builder-Anleitung und Skill setzen für diesen Ablauf GitHub
voraus, passend zur Replit-Integration.

## 7. Optionale Hilfswerkzeuge (vorher entscheiden)

Builder haben gefragt, ob der Coach mehr selbst erledigen kann. Für den empfohlenen
Weg braucht ihr keines dieser Werkzeuge. Jedes erhöht das Risiko; Admin und Builder
sollten vorher entscheiden.
Zwei davon empfehlen wir als optionale Ergänzung, mit Schritt-für-Schritt-Anleitung
unter [Optionale Helfer](builder/optional-helpers.md): `gh` in der Replit-Shell mit
einem Token mit minimalen Rechten und den Cloud-Browser für Coolify-Formulare unter
Aufsicht.

| Werkzeug | Was es kann | Was es nicht kann, und die Risiken |
|---|---|---|
| **GitHub-App in ChatGPT** ([OpenAI](https://help.openai.com/en/articles/11145903-connecting-github-to-chatgpt)) | Freigegebene Repositories lesen, damit der Coach prüfen kann, ob ein Repository und seine Dateien vorhanden sind. | Nur lesen. Zum Bearbeiten und Pushen verweist OpenAI auf Codex. Nur die nötigen Repositories freigeben. |
| **GitHub CLI (`gh`)** | Laut Replit kann `gh` in der **Shell** von Replit genutzt werden ([Git pane](https://docs.replit.com/features/workspace-tools/git-interface)). | ChatGPT hat keine Shell, der Coach kann `gh` also nicht ausführen; der Builder tippt die Befehle, die der Coach nennt. ⚠️ Prüfe, ob `gh` in deinem Projekt installiert ist. Nutzt ein Fine-grained Token, gespeichert in Replits **Secrets** als `GH_TOKEN`: für Prüfungen nur lesend auf ein Repository; ein separates 7-Tage-Token nur zum Anlegen eines Repositorys. Mitwirkende sehen die Werte von Secrets, daher das Token danach löschen. **Optional, empfohlen**: [Anleitung](builder/optional-helpers.md#a-github-cli-gh-in-der-replit-shell). |
| **Cloud-Browser in ChatGPT („mach das für mich“)** ([OpenAI](https://help.openai.com/en/articles/20001280-using-cloud-browser-in-chatgpt)) | In bezahlten Tarifen Websites in einem eigenen entfernten Browser bedienen, etwa Coolify-Formulare ausfüllen, während du zusiehst, mit Übernahme und Bestätigung wichtiger Aktionen. | Steuert nicht dein eigenes Browserfenster. Anmeldungen bleiben bis zum Ablauf bestehen. Laut OpenAI beseitigen die Schutzmaßnahmen gegen Prompt Injection „nicht jedes Risiko“. Websites können ihn blockieren. Nie für Passwörter, 2FA, geheime Werte, GitHub-Berechtigungen oder DNS. **Optional, nur unter Aufsicht, nur für Coolify-Formulare**: Der Builder meldet sich selbst an und bestätigt jede Änderung ([Anleitung](builder/optional-helpers.md#b-der-cloud-browser-von-chatgpt-für-coolify-formulare)). |
| **Playwright oder Chrome-Remote-Debugging** | Ein Programm steuert einen echten Browser. | Braucht eine lokale Einrichtung, die Nicht-Entwickler nicht betreiben sollten. Ein Programm mit Zugriff auf einen angemeldeten Browser kann alles, was das Konto kann, und gespeicherter Browserzustand kann zum Nachahmen des Kontos genutzt werden ([Playwright](https://playwright.dev/docs/auth)). Nicht empfohlen. |
| **Replit-MCP-Server** ([Replit](https://docs.replit.com/platforms/mcp-server)) | In MCP-Clients wie Codex oder Claude Code Replit-Apps finden, ansehen, ändern und veröffentlichen, die du bearbeiten darfst; die Änderungen macht der Replit Agent. | Berührt weder GitHub noch Coolify. „Publish“ bedeutet Hosting bei Replit, nicht Coolify. Die Replit-App in ChatGPT ist auf Apps aus demselben Chat beschränkt ([Replit in ChatGPT](https://docs.replit.com/features/platforms/chatgpt)). Eigene MCP-Server in ChatGPT sind für Business, Enterprise und Edu dokumentiert ([OpenAI](https://help.openai.com/en/articles/12584461-connecting-custom-mcp-servers-in-chatgpt)); ⚠️ Prüfe das für deinen Tarif. |

## 8. KI-Funktionen: von Replit verwaltete KI oder eigener Anbieter

Apps mit KI-Funktionen aus einem bezahlten Replit-Tarif nutzen oft **Replit AI
Integrations**: Replit verwaltet die Zugangsdaten des Anbieters und rechnet die
Nutzung über Replit-Credits ab
([Replit](https://docs.replit.com/features/integrations/replit-ai-integrations)).
Dieser Zugang kommt nicht mit zu Coolify. Replits Dokumentation sagt weder, wie
die App diese Zugangsdaten erhält, noch dass sie anderswo funktionieren
(⚠️ Prüfen). Das Kit behandelt sie daher als Replit-exklusiv.

| Option | Geeignet für | Nachteile |
|---|---|---|
| **API des Anbieters direkt** (OpenAI, Anthropic, xAI) | Die meisten Apps; ein Anbieter, den der Builder schon kennt | API-Konto und Abrechnung getrennt vom Chat-Abo; ein Schlüssel pro App mit Ausgabenlimit |
| **KI-Gateway** (OpenRouter, Vercel AI Gateway) | Modelle ausprobieren oder wechseln, mehrere Anbieter mit einem Schlüssel | Zusätzlicher Vermittler mit eigenem Konto, Gebühren und Datenregeln |
| **Replit AI Integrations behalten** | Apps, die auf Replit gehostet bleiben | Auf Coolify nicht nutzbar |

Der [Skill coolify-ready](../../replit-skill/coolify-ready/SKILL.md) ersetzt von
Replit verwaltete KI durch Anbieter-Einstellungen aus Umgebungsvariablen. Replits
**Run** funktioniert weiter mit einem Schlüssel in Replit Secrets. Anleitung für
Builder: [Einen KI-Anbieter für deine App wählen](builder/ai-providers.md).

## Vergleich auf einen Blick

| Ansatz | Wer übernimmt es? | Aufwand für den Builder | Aufwand für den Admin | Empfehlung |
|---|---|---|---|---|
| Replit-Agent-Skill | Replit Agent | Gering (Agent fragen) | Keiner | Fester Bestandteil |
| ChatGPT mit Replit-Integration | Builder mit Coach | Gering | Keiner | Optional |
| GitHub-Organisation und Auto-Deploy | Coolify (automatisch) | Sehr gering (Push) | Einmalig | Empfohlen |
| Builder legt Apps auf separatem Host an | Builder | Mittel | Team, Server und Quelle einmalig einrichten | Empfohlen |
| Admin legt Apps auf einem Host an | Admin | Keiner | Pro App | Alternative |
| Coolify-API | Skript oder Action | Sehr gering | Einrichtung und Wartung | Für Fortgeschrittene |
| GitHub weglassen | Builder oder Admin von Hand | Hoch | Hoch | Nicht empfohlen |
| Optionale Hilfswerkzeuge (Abschnitt 7) | Builder, der ein Werkzeug beaufsichtigt | Mittel bis hoch | Entscheidung und Einrichtung | Vorher entscheiden |
