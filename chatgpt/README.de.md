# Einen ChatGPT-Coach für das Deployment einrichten

[English](README.md) · **Deutsch**

Der Coach ist eine optionale, empfohlene Ergänzung zur
[Builder-Anleitung](../docs/de/builder/README.md). Er folgt ihren Schritten in
derselben Reihenfolge und verwendet dieselben Namen:

| Wann | Schritt der Builder-Anleitung |
|---|---|
| **Hier den Coach einrichten**, vor oder parallel zu Schritt 1 | [1. GitHub-Konto verifizieren und der Organisation des Admins beitreten](../docs/de/builder/01-create-github-account.md) |
| Danach hilft er bei | [2. Eine Replit-App mit GitHub verbinden](../docs/de/builder/02-connect-replit-to-github.md) |
| | [3. Die App für Coolify vorbereiten](../docs/de/builder/03-make-app-coolify-ready.md) |
| | [4. Die App auf Coolify bereitstellen](../docs/de/builder/04-deploy-on-coolify.md) |
| | [5. Updates und neue Apps](../docs/de/builder/05-updates-and-new-apps.md) |
| | [Fehlerbehebung](../docs/de/builder/troubleshooting.md) |

Jede Schrittseite enthält einen Kasten **💬 Frag deinen ChatGPT-Coach** mit
einer Beispielnachricht zum Kopieren. Die Einrichtung dauert etwa fünf
Minuten und erfordert ein ChatGPT-Konto.

## Einrichten

1. Lege in ChatGPT über **New project** ein neues Projekt an und nenne es
   `Replit to Coolify coach`. Lass es privat.
2. Öffne im Projekt **⋯ → Project settings → Instructions**. Kopiere den gesamten
   Text aus den [Coach-Anweisungen](INSTRUCTIONS.md) in dieses Feld und speichere
   die Einstellungen. Wenn das Menü anders aussieht, hilft dir
   [OpenAIs Anleitung zu Projekten](https://help.openai.com/en/articles/10169521-projects-in-chatgpt).
3. Starte im Projekt einen Chat, zum Beispiel mit: **„Ich folge der
   Builder-Anleitung und bin bei Schritt 1. Ich bin neu bei GitHub. Hilf mir
   auf Deutsch, eine bestehende Replit-App zu Coolify umzuziehen, ohne sie
   offline zu nehmen.“** Passe die Schrittnummer an. Öffne für jede App einen
   eigenen Chat. Du kannst `DEPLOY_NOTES.md` teilen, nachdem du private
   Angaben entfernt hast.

Der Coach begleitet dich zuerst durch die
[GitHub-Einrichtung](../README.de.md#hier-starten-zuerst-github-einrichten).
Danach geht es mit Replit und Coolify weiter.

## Was er kann und was nicht

Der Coach erklärt und leitet an; **klicken musst du selbst**. Er kann sich
nicht anmelden und in GitHub oder Coolify weder klicken noch Berechtigungen
erteilen oder Einstellungen ändern.

Der Coach funktioniert auch ohne Verbindung zu Replit. Die
[Replit-Integration in ChatGPT](https://docs.replit.com/features/platforms/chatgpt)
kann Apps erstellen, verändern und prüfen, auf die sie Zugriff hat. Eine
Verbindung allein bedeutet nicht, dass sie ein älteres Projekt öffnen kann.
Im Zweifel öffne die App direkt im Replit-Editor. Für eine einmalige Sitzung
ohne Projekt kannst du die Anweisungen in einen normalen Chat kopieren.
Nutze Projects statt eines neuen eigenen GPTs: [OpenAI nennt den 11. Dezember
2026 als regulären Einstellungstermin für eigene GPTs](https://help.openai.com/en/articles/20001519-custom-gpt-retirement-and-migration-faq),
mit Ausnahmen für bestimmte Workspaces.

Gib dem Coach niemals Passwörter, Zugriffs-Token, private Schlüssel,
Wiederherstellungscodes oder andere geheime Werte. Gib diese nur bei dem
Dienst ein, der sie benötigt.
