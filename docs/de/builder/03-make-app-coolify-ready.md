# Schritt 3: Die App für Coolify vorbereiten

[English](../../builder/03-make-app-coolify-ready.md) · [← Zur Übersicht](README.md)

**Zeitaufwand:** etwa 15–30 Minuten pro App. Meist wartest du auf den Replit
Agent. **Häufigkeit:** einmal pro App. Neue Apps kannst du von Anfang an für
Coolify vorbereiten (siehe unten).

---

## Was du hier tust und warum

Replit führt Apps auf seine eigene Weise aus. Coolify setzt auf
**Container**: abgeschlossene Pakete mit der App und allem, was sie braucht
(siehe [Glossar](glossary.md#container)). Damit Coolify die App bauen und
ausführen kann, braucht sie ein paar Anpassungen:

- Eine **Bauanleitung** (`Dockerfile` oder, bei Apps mit mehreren Teilen,
  `docker-compose.yaml`) sagt Coolify, wie es die App baut und startet.
- Die App muss **am richtigen Port lauschen** (der „Türnummer“, an der
  Anfragen ankommen) und Anfragen von außerhalb von Replit annehmen.
- **Geheime Werte** (Passwörter und API-Schlüssel) müssen aus den
  Einstellungen kommen, nicht im Code stehen.
- **Replit-exklusive Funktionen** (zum Beispiel integrierte Datenbank,
  Dateispeicher oder Anmeldung) müssen eventuell durch Standardlösungen
  ersetzt werden, weil sie nur auf Replit funktionieren.

Du musst den Code nicht selbst ändern. Dieses Projekt enthält eine
**Anleitungsdatei für den Replit Agent**. Der Agent kann sie befolgen und dir
erklären, was er geändert hat.

> **Wo du die Anleitungsdatei findest:**
> [`replit-skill/coolify-ready/SKILL.md`](../../../replit-skill/coolify-ready/SKILL.md).
> Es ist ein Replit-**Skill** namens **coolify-ready**. Seine Inhalte werden
> separat gepflegt. Falls Hinweise in diesem Ordner von dieser Seite
> abweichen, folge den Hinweisen im Ordner.

Mehr Hilfe findest du in der [Anleitung zum Replit-Skill](../../../replit-skill/README.de.md).

---

## Dem Replit Agent die Anweisungen geben

Es gibt zwei Möglichkeiten. **Option A ist am besten, wenn du viele Apps
baust**, weil du sie nur einmal einrichtest.

### Option A: Als Skill zum Workspace hinzufügen (einmal einrichten, überall nutzen)

**Skills** sind wiederverwendbare Anweisungen, die der Agent bei Bedarf
lädt. Einmal zum Workspace hinzugefügt, stehen ihm die Coolify-Anweisungen
in **jeder** alten oder neuen App zur Verfügung.

1. Hole den Ordner `replit-skill/coolify-ready/` aus diesem Projekt. Öffne
   ihn auf der GitHub-Seite des Projekts und lade die Dateien herunter
   oder bitte den Admin um eine `.zip`-Datei.
2. Öffne in Replit **Settings** → **Customization** → **Skills**
   *(Bezeichnungen können abweichen)*.
3. Klicke auf **Create skill**, dann auf **Choose file or folder**.
   Lade den Ordner `coolify-ready` (oder die `.zip`-Datei) hoch.
4. Prüfe, ob der Skill **eingeschaltet** ist.

**Wenn du Skills nicht findest:** Replit entwickelt die Funktion noch
weiter. Was du nutzen kannst, hängt vom Tarif ab. Verwende dann Option B.

> Skills gelten nur für **neue** Agent-Unterhaltungen. Wenn schon ein
> Chat offen ist, starte nach dem Hinzufügen einen neuen.

### Option B: Den Skill in einer App speichern (pro App)

Replit erkennt Skills auch direkt in einer App, wenn sie am vorgesehenen
Ort liegen: **`.agents/skills/coolify-ready/SKILL.md`**. Steht die Datei
genau dort, findet der Agent sie von selbst.

1. Öffne
   [`replit-skill/coolify-ready/SKILL.md`](../../../replit-skill/coolify-ready/SKILL.md)
   in diesem Projekt und kopiere den ganzen Text.
2. Lege in deinem Repl die Datei **`.agents/skills/coolify-ready/SKILL.md`** an:
   - Erstelle unter **Files** den Ordner `.agents`, darin den Ordner
     `skills`, darin den Ordner `coolify-ready` und darin die Datei
     `SKILL.md`. Füge den Text ein und speichere die Datei.
   - Achte auf die genaue Schreibweise: der Punkt vor `.agents`, das `s`
     am Ende von `skills` und die Großbuchstaben in `SKILL.md`.
   - **Der Ordner `.agents` ist nicht sichtbar?** Namen, die mit einem
     Punkt beginnen, sind „versteckt“. Suche im Menü von **Files** nach
     **Show hidden files** *(Bezeichnung kann abweichen)*. Du kannst
     auch den Agent bitten: *„Erstelle die Datei
     .agents/skills/coolify-ready/SKILL.md mit genau diesem Text:“* und
     anschließend den Text einfügen.
3. Starte einen **neuen** Agent-Chat, damit der Agent den Skill bemerkt.

**Ausweichlösung:** Sollte Replit den Skill nicht erkennen, speichere den
Text in einer beliebigen Datei im Repl, zum Beispiel `coolify-ready.md`.
Der Agent findet sie dann **nicht** selbst. Schreibe bei jeder Anfrage:
*„Lies coolify-ready.md und befolge die Anweisungen.“*

---

## Den Agent mit der Anpassung beauftragen

Öffne den **Agent**-Chat in deinem Repl und schreibe zum Beispiel:

> Bitte bereite diese App für die Bereitstellung auf Coolify vor. Nutze den
> Skill coolify-ready. Entferne keine Funktionen. Erkläre mir danach in
> einfachen Worten, was du geändert hast, welchen Port die App verwendet
> und welche Umgebungsvariablen (Secrets) ich in Coolify eintragen muss.

**Was du siehst:** Der Agent liest deine App, ändert oder ergänzt Dateien
(wahrscheinlich ein neues `Dockerfile` oder eine `docker-compose.yaml`),
testet die App gegebenenfalls und fasst seine Arbeit zusammen.

> **💬 Frag deinen ChatGPT-Coach** *(optional)*. Der Replit Agent ändert den
> Code; der Coach hilft dir, das Ergebnis zu verstehen und zu prüfen:
>
> *„Ich bin bei Schritt 3 der Builder-Anleitung. Der Replit Agent hat den
> Skill coolify-ready genutzt und diese Zusammenfassung geschrieben (ohne
> geheime Werte): [einfügen]. Hilf mir, sie vor dem Push mit der Liste
> ‚Fertig? Prüfe‘ abzugleichen.“*
>
> Teile nur die **Namen** der Umgebungsvariablen, niemals ihre Werte.

### Die Zusammenfassung des Agents aufbewahren

Kopiere **die abschließende Zusammenfassung** an einen sicheren Ort. In
Schritt 4 brauchst du oder der Admin:

- [ ] **Build Pack:** Verwendet die App ein `Dockerfile` oder eine
      `docker-compose.yaml`?
- [ ] **Port:** Unter welcher Nummer nimmt die App Anfragen an, etwa
      `3000`, `5000` oder `8080`?
- [ ] **Umgebungsvariablen:** Die Namen, etwa `DATABASE_URL` oder
      `OPENAI_API_KEY`. (Nur die Namen. Füge echte geheime Werte niemals
      in einen Chat oder eine Notiz ein, die andere sehen können.)
- [ ] **Datenbank oder Dateispeicher:** Braucht die App etwas davon?
      Falls ja, kann der Admin bei der Einrichtung in Coolify helfen.

### Prüfen, ob die App auf Replit noch funktioniert

Klicke in Replit auf **Run** und benutze die App wie gewohnt. Die
Änderungen sollen auf Replit nichts kaputtmachen. Falls etwas nicht
funktioniert, schildere es dem Agent in einfachen Worten.

### Änderungen an GitHub senden

Sende die Änderungen wie in
[Schritt 2, Abschnitt 4](02-connect-replit-to-github.md#4-code-zum-ersten-mal-pushen):
Schreibe eine Nachricht wie `Make app Coolify-ready`, klicke auf
**Commit** und dann auf **Push**. Prüfe die Änderungen auf geheime Werte
und kontrolliere das vereinbarte `owner/repo` und den Zielbranch vor dem Push.

**Warum:** Coolify sieht nur den Stand auf GitHub, nicht Änderungen, die
allein in Replit liegen.

---

## Bestehende und neue Apps

### Bestehende Apps (bereits auf Replit gebaut)

Führe die Schritte auf dieser Seite einmal pro App aus. Ältere Apps nutzen
häufiger **Replit-exklusive Funktionen**. Wenn der Agent etwas ersetzen
musste (zum Beispiel Replits integrierte Datenbank), frage ihn:

> Welche Daten müssen von Replit in die neue Umgebung umgezogen werden,
> und wie geht das?

Gib die Antwort an den Admin weiter, **bevor** du Besucher auf Coolify
umleitest, damit keine Daten verloren gehen.

### Neue Apps (von Grund auf)

Bereite die App **von Anfang an** für Coolify vor. Das ist leichter, als
sie nachträglich anzupassen:

- Wenn der **Workspace-Skill** eingerichtet ist (Option A), schreibe schon
  in deiner ersten Anfrage an den Agent etwa:

  > Baue mir eine App zur Rezeptsuche. Sie wird auf Coolify gehostet. Nutze
  > deshalb von Anfang an den Skill coolify-ready (mit Dockerfile, Port
  > und Secrets aus Umgebungsvariablen und ohne Replit-exklusive Dienste).

- Wenn du Option B nutzt, lege `.agents/skills/coolify-ready/SKILL.md`
  zuerst im neuen Repl an und schicke dann eine Anfrage wie oben.

> **Tipp:** Die Replit-Projektdatei `replit.md` liest der Agent in jeder
> Unterhaltung zu dieser App. Ergänze einen Satz wie *„Diese App wird
> auf Coolify bereitgestellt. Nutze immer den Skill coolify-ready.“*

---

## Wenn es anders aussieht

- **Der Agent sagt, die App sei schon für Coolify bereit:** Lass dir
  trotzdem den Port und die Liste der Umgebungsvariablen bestätigen.
- **Der Agent schlägt vor, auf Replit bereitzustellen:** Lehne ab. Erinnere
  ihn daran, dass die App auf Coolify laufen und die Anleitung befolgen soll.
- **Der Agent fragt nach einer Entscheidung, die du nicht verstehst:**
  Bitte ihn, die Optionen einfach zu erklären und eine zu empfehlen, oder
  reiche die Frage an den Admin weiter.
- **Die App funktioniert nach den Änderungen nicht mehr auf Replit:**
  Beschreibe dem Agent, was du siehst (kopiere rote Fehlermeldungen). Du
  kannst mit Replits **checkpoints** oder **rollback** auch zum Stand vor
  der Änderung zurückkehren *(Bezeichnung kann abweichen)*.

Weitere Hilfe: [Fehlerbehebung](troubleshooting.md#der-replit-agent).

---

## Fertig? Prüfe:

- [ ] Die App enthält ein `Dockerfile` oder eine `docker-compose.yaml`.
- [ ] Du hast Build Pack, Port und Namen der Umgebungsvariablen notiert.
- [ ] Die App funktioniert weiterhin, wenn du in Replit auf **Run** klickst.
- [ ] Du hast die Änderungen an GitHub **gepusht**.

Weiter: [Schritt 4: Die App auf Coolify bereitstellen](04-deploy-on-coolify.md)

*Quellen: Replit-Dokumentation, „Agent Customization“
(<https://docs.replit.com/features/agent/agent-customization>) und „replit.md“
(<https://docs.replit.com/features/project-setup/replit-dot-md>).*
