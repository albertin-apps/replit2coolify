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
2. Öffne im Projekt **⋯ → Project settings → Instructions**. Kopiere den
   gesamten Text der Coach-Anweisungen, [Deutsch](INSTRUCTIONS.de.md) oder
   [Englisch](INSTRUCTIONS.md), in dieses Feld und speichere die
   Einstellungen. Beide haben weniger als 5.000 Zeichen und passen in das Feld.
3. Füge die Coach-Referenz als **Projektdatei** hinzu: Lade
   [REFERENCE.de.md](REFERENCE.de.md) (Englisch: [REFERENCE.md](REFERENCE.md))
   über GitHubs Schaltfläche **Download raw file** herunter und lade sie ins
   Projekt hoch. Sie enthält die Prüfpunkte für jeden Schritt. Wenn dein Tarif
   mehr Dateien erlaubt, kannst du zusätzlich die
   [Seiten der Builder-Anleitung](../docs/de/builder/README.md) hochladen.
   Wenn die Menüs anders aussehen, hilft
   [OpenAIs Anleitung zu Projekten](https://help.openai.com/en/articles/10169521-projects-in-chatgpt).
4. Starte im Projekt einen Chat, zum Beispiel mit: **„Ich folge der
   Builder-Anleitung. Ich bin neu bei GitHub. Hilf mir auf Deutsch, eine
   bestehende Replit-App zu Coolify umzuziehen, ohne sie offline zu nehmen.“**
   Der Coach fragt zuerst, welche Schritte du schon erledigt hast, und
   überspringt sie. Öffne für jede App einen eigenen Chat. Du kannst
   `DEPLOY_NOTES.md` teilen, nachdem du private Angaben entfernt hast.

## Coach schon eingerichtet? So aktualisierst du ihn

Projektdateien und Anweisungen aktualisieren sich nicht von selbst, und alte
Chats behalten den alten Stand. Wenn du den Coach schon eingerichtet hast und
besonders wenn du pausiert hast, während sich die Coolify-Einrichtung geändert
hat, aktualisiere ihn, bevor du weitermachst. Vergleiche die Zeile
**Kit-Stand** oben in [REFERENCE.de.md](REFERENCE.de.md) auf GitHub: Zeigt
deine hochgeladene Kopie ein älteres Datum, aktualisiere.

1. Öffne in ChatGPT dein bestehendes Projekt `Replit to Coolify coach`.
2. Öffne **⋯ → Project settings → Instructions**, lösche den gesamten alten
   Text und füge die aktuelle [INSTRUCTIONS.de.md](INSTRUCTIONS.de.md)
   (Englisch: [INSTRUCTIONS.md](INSTRUCTIONS.md)) ein. Speichere.
3. Lösche in den Projektdateien die alte `REFERENCE.de.md` und alle früher
   hochgeladenen Anleitungsseiten. Lade dann die aktuelle
   [REFERENCE.de.md](REFERENCE.de.md) (Englisch: [REFERENCE.md](REFERENCE.md))
   hoch und, falls du sie nutzt, die aktuellen
   [Seiten der Builder-Anleitung](../docs/de/builder/README.md). Behalte keine
   alten und neuen Kopien nebeneinander; sonst liest der Coach womöglich die
   veraltete.
4. Starte im Projekt einen **neuen Chat**, zum Beispiel mit: **„Das Kit wurde
   aktualisiert. Ich habe bei Schritt [Nummer] aufgehört. Prüfe, was ich schon
   erledigt habe, und mach dort weiter.“** Der Coach geht seine Checkliste der
   erledigten Schritte neu durch und sagt dir, welche früheren Hinweise
   veraltet sein können.
5. Nach einer Pause? Prüfe die Teile der Einrichtung, die sich geändert haben:
   dass du noch Mitglied der GitHub-Organisation des Admins bist, dass du dort
   private Repositorys anlegen kannst
   ([Schritt 1](../docs/de/builder/01-create-github-account.md)) und dass du
   dich bei Coolify anmelden und in dein Team wechseln kannst
   ([Schritt 4](../docs/de/builder/04-deploy-on-coolify.md#1-bei-coolify-anmelden)).
   Wenn etwas nicht klappt, frag den Admin, statt es zu umgehen.

<details>
<summary>Warum die Anweisungen aufgeteilt sind</summary>

Die frühere einzelne Anweisungsdatei hatte rund 10.000 Zeichen und passte
laut Rückmeldung von Buildern nicht in das Feld **Instructions**. OpenAI
nennt kein Zeichenlimit für Projektanweisungen; Nutzer berichten von etwa
8.000 Zeichen (⚠️ Prüfen). Die kurzen Anweisungen bleiben deutlich darunter,
die ausführliche Referenz liegt in einer Projektdatei. Projekte erlauben
5 Dateien bei Free, 25 bei Go und Plus und 40 bei Pro und Business-Tarifen
([OpenAI-Dateilimits](https://help.openai.com/en/articles/8555545-uploading-files-audio-and-videos-to-chatgpt)).

Der Coach kann auch Links zur Anleitung auf GitHub folgen. Das klappt aber
nicht immer zuverlässig und ersetzt nicht das Aktualisieren der Dateien.

</details>

Der Coach begleitet dich zuerst durch die
[GitHub-Einrichtung](../README.de.md#hier-starten-zuerst-github-einrichten).
Danach geht es mit Replit und Coolify weiter.

## Was er kann und was nicht

Der Coach erklärt und leitet an; **klicken musst du selbst**. Er kann sich
nicht anmelden und in GitHub oder Coolify weder klicken noch Berechtigungen
erteilen oder Einstellungen ändern.

Der Coach funktioniert auch ohne Verbindung zu Replit. Die
[Replit-Integration in ChatGPT](https://docs.replit.com/features/platforms/chatgpt)
arbeitet derzeit nur mit Apps, die im selben ChatGPT-Chat erstellt wurden,
nicht mit Apps, die du in Replit gebaut hast, und veröffentlicht auf Replit.
Nutze sie für diesen Ablauf nicht, sondern den Replit Agent in deinem Projekt.
Optionale Werkzeuge (die GitHub-App in ChatGPT nur zum Lesen, den
Cloud-Browser von ChatGPT, die GitHub CLI in Replits Shell, Replits
MCP-Server) und ihre Risiken stehen in der
[Coach-Referenz](REFERENCE.de.md#optionale-werkzeuge).
Keines davon ist nötig. Zwei empfehlen wir als optionale Ergänzung, `gh` in
Replits Shell und den beaufsichtigten Cloud-Browser für Coolify-Formulare;
siehe [Optionale Helfer](../docs/de/builder/optional-helpers.md). Für eine einmalige Sitzung
ohne Projekt kannst du die Anweisungen in einen normalen Chat kopieren.
Nutze Projects statt eines neuen eigenen GPTs: [OpenAI nennt den 11. Dezember
2026 als regulären Einstellungstermin für eigene GPTs](https://help.openai.com/en/articles/20001519-custom-gpt-retirement-and-migration-faq),
mit Ausnahmen für bestimmte Workspaces.

Gib dem Coach niemals Passwörter, Zugriffs-Token, private Schlüssel,
Wiederherstellungscodes oder andere geheime Werte. Gib diese nur bei dem
Dienst ein, der sie benötigt.
