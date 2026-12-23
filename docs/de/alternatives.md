# Alternativen für den Ablauf Replit → GitHub → Coolify

[English](../alternatives.md) · **Deutsch**

Hier vergleichen wir verschiedene Wege, Apps von Replit auf einen eigenen
Coolify-Server zu bringen. Der Vergleich richtet sich an **Builder ohne
Programmiererfahrung**. Du kannst mehrere Ansätze kombinieren.

**Empfohlene Kombination:** Der Replit Agent passt die App mithilfe des Skills an.
Eine gemeinsame GitHub-Organisation erspart wiederholte Zugriffsfreigaben, und
Coolify kann nach einem Push automatisch neu bereitstellen. Der Admin oder der
Builder legt jede App einmalig in Coolify an. ChatGPT kann euch zusätzlich als
Coach begleiten.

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
| Änderungen bleiben im Replit-Projekt und lassen sich wie gewohnt an GitHub senden. | Der Agent kann sich nicht für dich bei GitHub oder Coolify anmelden. |

**Fazit:** Nutze den Skill für die Änderungen am App-Code.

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
- ⚠️ Ob ChatGPT eine **außerhalb von ChatGPT erstellte App** öffnen kann, geht
  aus den Unterlagen nicht eindeutig hervor. Öffne bestehende Apps direkt in
  Replit und nutze dort den Skill.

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
Jede App muss einmal in Coolify angelegt werden. Wenn die automatische
Bereitstellung aktiviert ist, führt ein Push auf den gewählten Branch zu
einem neuen Deployment. Siehe [Admin-Schritt 3](admin/03-github-app.md).

| Vorteile | Nachteile |
|---|---|
| Keine neue GitHub-Freigabe pro App. | Der Admin muss den Zugriff einmalig einrichten. |
| Im Alltag genügt ein Push über Replits Git-Bereich oder Agent. | Beim Anlegen des Repositorys musst du die Organisation statt deines persönlichen Kontos auswählen. |
| Der Admin kann helfen, ohne deine Anmeldedaten zu benötigen. | Je nach Vorgaben der Organisation muss der Admin Replits OAuth-Zugriff einmal genehmigen. |

**Fazit:** Das ist der empfohlene Weg, wenn ihr regelmäßig neue Apps anlegt.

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

## 4. Der Admin übernimmt Coolify

Der Builder arbeitet nur in Replit und GitHub. Sobald ein Repository fertig
ist, schickt er dem Admin den Namen. Der Admin legt die App in Coolify an,
trägt Domain und geheime Werte ein und schickt den Link zurück. Siehe
[Admin-Schritt 4](admin/04-builder-access.md).

| Vorteile | Nachteile |
|---|---|
| Der Builder muss Coolify nicht bedienen. | Neue Apps warten auf den Admin. |
| Weniger Konten und Berechtigungen. | Geheime Werte müssen sicher an den Admin übergeben werden. |
| Der Admin kann Fehler in der Konfiguration früh erkennen. | Bei vielen neuen Apps entsteht wiederkehrender Aufwand. |

**Fazit:** Gut für den Einstieg. Wenn der Builder später selbst Apps anlegen
möchte, könnt ihr ihm gezielt Coolify-Zugriff geben.

## 5. Automatisierung über die Coolify-API

Ein Skript oder eine GitHub Action legt die Anwendung über die Coolify-API
für ein Repository an und kann sie auch direkt bereitstellen. Siehe
[Admin-Schritt 6](admin/06-api-automation.md).

| Vorteile | Nachteile |
|---|---|
| Eine neue App kann auf Knopfdruck oder automatisch angelegt werden. | Jemand muss sich mit APIs, Token und YAML auskennen. |
| Einheitliche Einstellungen für Domains und Ressourcenlimits. | API-Felder können sich zwischen Coolify-Versionen ändern. |
| | Schreibberechtigte Token sind sensibel. |
| | Coolify muss von GitHub-Runnern aus erreichbar sein. |

**Fazit:** Optional und für Fortgeschrittene. Es lohnt sich vor allem, wenn das
manuelle Anlegen vieler neuer Apps zu viel Zeit kostet.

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

## Vergleich auf einen Blick

| Ansatz | Wer übernimmt es? | Aufwand für den Builder | Aufwand für den Admin | Empfehlung |
|---|---|---|---|---|
| Replit-Agent-Skill | Replit Agent | Gering (Agent fragen) | Keiner | Fester Bestandteil |
| ChatGPT mit Replit-Integration | Builder mit Coach | Gering | Keiner | Optional |
| GitHub-Organisation und Auto-Deploy | Coolify (automatisch) | Sehr gering (Push) | Einmalig | Empfohlen |
| Admin legt Apps in Coolify an | Admin | Keiner | Pro App | Für den Einstieg |
| Builder legt Apps in Coolify an | Builder | Mittel | Einmalige Einladung | Später möglich |
| Coolify-API | Skript oder Action | Sehr gering | Einrichtung und Wartung | Für Fortgeschrittene |
| GitHub weglassen | Builder oder Admin von Hand | Hoch | Hoch | Nicht empfohlen |
