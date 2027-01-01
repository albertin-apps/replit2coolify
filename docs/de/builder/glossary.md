# Glossar

[English](../../builder/glossary.md) · [← Zur Übersicht](README.md)

Die Fachbegriffe dieses Leitfadens, alphabetisch geordnet und einfach erklärt.

---

### Admin

Die Person, der die GitHub-Organisation gehört und die den Coolify-Server
betreibt. Sie kümmert sich um die einmalige technische Einrichtung und hilft
bei Fragen zum Server.

### Agent (Replit Agent)

Der KI-Assistent von Replit. Du beschreibst in einfachen Worten, was du
möchtest, und er schreibt oder ändert den Code.

### API-Schlüssel

Ein geheimes Passwort, mit dem deine App einen anderen Dienst nutzen kann,
etwa einen KI- oder Zahlungsdienst. Behandle es wie deine Bank-PIN: Schreibe
es nie in den Code und teile es nicht öffentlich. Für KI legst du in der
Konsole des Anbieters einen Schlüssel pro App an; ein Chat-Abo für ChatGPT,
Claude oder Grok enthält keinen. Siehe
[Einen KI-Anbieter für deine App wählen](ai-providers.md).

### Auto Deploy

Eine Coolify-Einstellung: Bei neuem Code auf dem konfigurierten GitHub-Branch
baut und startet Coolify die bestehende App von selbst neu.

### Branch

Eine eigene Entwicklungslinie im Versionsverlauf des Codes. Normalerweise
verwendest du nur eine, meist **`main`**.

### Build

Aus dem Code wird eine lauffähige App gebaut. Coolify macht das bei jeder
Bereitstellung.

### Build Pack

Bestimmt, wie Coolify die App baut. In diesem Leitfaden verwendest du meist
**Dockerfile** (eine Bauanleitung) oder **Docker Compose** (für mehrere
zusammenarbeitende Teile). Coolifys Standardeinstellung **Nixpacks** versucht,
die richtige Vorgehensweise zu erraten. Darauf verlassen wir uns hier nicht.

### Commit

Ein gespeicherter Stand deines Codes mit einer kurzen Beschreibung, etwa
„Suchfeld hinzufügen“. Commits bleiben in Replit, bis du sie **pushst**.

### Container

Ein abgeschlossenes Paket mit einer App und allem, was sie zum Betrieb
braucht. Coolify führt jede App getrennt von anderen Apps in Containern aus.

### Coolify

Kostenlose Open-Source-Software für das Hosting von Web-Apps. Ähnlich wie beim
Hosting auf Replit, aber auf einem Server, den du oder der Admin kontrolliert.
Website: <https://coolify.io>.

### Deploy / Deployment

Eine Version der App live im Internet bereitstellen. Unter **Deployments**
listet Coolify jede Bereitstellung mit ihrem Protokoll auf.

### DNS / DNS-Eintrag

Das Adressbuch des Internets. Ein DNS-Eintrag verbindet einen Namen wie
`myapp.example.com` mit einem Server. Der Admin richtet ihn ein.

### Docker Compose (`docker-compose.yaml`)

Eine Bauanleitung für eine App mit mehreren Teilen, etwa einer Website und
einer Datenbank. Die Datei beschreibt auch, wie die Teile verbunden sind.

### Dockerfile

Eine Datei mit einer Schritt-für-Schritt-Anleitung, wie eine App in einem
Container gebaut und gestartet wird.

### Domain

Eine Webadresse wie `myapp.example.com`. Adressen mit `example.com` sind hier
erfundene Beispiele.

### Git

Das System, das den Codeverlauf festhält (Commits, Branches, Pushes). Replits
**Git**-Werkzeug bietet dafür Schaltflächen.

### GitHub

Eine Website für Code-Repositories. GitHub vermittelt: Replit sendet Code
dorthin, Coolify holt ihn von dort. <https://github.com>.

### GitHub App

Eine vom Admin eingerichtete Verbindung. Sie erlaubt Coolify, freigegebene
Repositories zu lesen und bei einem Push benachrichtigt zu werden. Das ist
von Replits Schreibberechtigung auf GitHub getrennt.

### HTTPS / Zertifikat

Das Schloss in der Browser-Adressleiste zeigt an, dass die Verbindung
verschlüsselt ist. Wenn eine Domain auf den Server zeigt, holt Coolify das
Zertifikat automatisch.

### KI-Gateway

Ein Dienst, der die KI-Anfragen deiner App mit einem Schlüssel an viele
Modelle verschiedener Unternehmen weiterleitet, etwa OpenRouter oder Vercel
AI Gateway. Damit steht ein weiteres Unternehmen mit eigenen Gebühren und
Datenregeln zwischen deiner App und dem Modell. Siehe
[Einen KI-Anbieter für deine App wählen](ai-providers.md).

### Log

Ein Protokoll, das in technischer Sprache mitläuft. Wenn etwas schiefgeht,
steht der wichtigste Hinweis meist in den letzten Zeilen.

### Organisation (GitHub-Organisation)

Ein gemeinsamer Arbeitsbereich auf GitHub. Im empfohlenen Ablauf gehört er
dem Admin, der dich als Mitglied einlädt, bevor du Replit verbindest. Der
Admin erteilt der Coolify GitHub App separat Zugriff.

### Port

Eine nummerierte „Tür“ auf dem Server, an der die App Anfragen annimmt,
beispielsweise `3000`. Coolify braucht diese Nummer unter **Ports Exposes**,
um Besucher an die richtige Tür zu leiten.

### Privates Repository

Ein Repository, das nur für berechtigte Personen und Integrationen sichtbar
ist. Die Website der App kann trotzdem öffentlich sein.

### Pull

Änderungen von GitHub nach Replit holen. Nur nötig, wenn sich der Code
außerhalb deines Repls geändert hat.

### Push

Deine Commits von Replit an GitHub senden. Ein Push auf den konfigurierten
Branch kann ein Deployment einer bestehenden Coolify-App auslösen, wenn
Auto Deploy aktiviert ist.

### Remote

Gits Begriff für „die Kopie an einem anderen Ort“. In diesem Leitfaden ist
das die Kopie auf GitHub, meist mit dem Namen `origin`.

### Repl

Replits früherer Name für ein Projekt. Heute findest du deine Projekte unter
**Library** → **Projects**.

### Replit-exklusive Funktionen

Dienste, die nur funktionieren, solange die App auf Replit läuft, etwa
Replits Datenbank, Dateispeicher oder Anmeldung. Für Coolify müssen sie
ersetzt werden.

### Repository (Repo)

Der Ordner eines Projekts auf GitHub, einschließlich des gesamten
Codeverlaufs. Du verwendest ein Repository pro App.

### Secrets

So nennt Replit Umgebungsvariablen mit geheimen Werten. Coolify hält seine
eigene Kopie unter **Environment Variables**.

### Skill (Replit-Skill)

Wiederverwendbare Anweisungen, die du zu deinem Replit-Workspace hinzufügst.
Der Agent lädt sie bei Bedarf. Dieses Projekt enthält den Skill
**coolify-ready** unter `replit-skill/coolify-ready/SKILL.md`. In einem Projekt
lädt Replit Skills automatisch aus `.agents/skills/<name>/SKILL.md`.

### Umgebungsvariable

Eine benannte Einstellung, die die App beim Start ausliest, etwa
`DATABASE_URL` oder `OPENAI_API_KEY`. Sie dient für geheime Werte und
Einstellungen, die sich zwischen Replit und Coolify unterscheiden. In Replit
heißt die Funktion **Secrets**.

### Wiederherstellungscodes

Ersatzschlüssel für dein GitHub-Konto, falls du dein Telefon verlierst. Sie
sind einmalig verwendbar. Bewahre sie sicher und vertraulich auf.

### Zwei-Faktor-Authentifizierung (2FA)

Anmeldung mit Passwort **und** einem Code von deinem Telefon (oder mit einem
Passkey). GitHub verlangt 2FA von Personen, die Code veröffentlichen.
