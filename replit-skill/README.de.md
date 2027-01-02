# Eine Replit-App für Coolify vorbereiten

[English](README.md) · **Deutsch**

Dieser Skill erklärt dem Replit Agent, wie er deine App für einen anderen
Server vorbereitet, ohne dass der vertraute **Run**-Button aufhört zu
funktionieren. Bei der Vorbereitung pusht und deployt er nichts und überträgt
keine Produktivdaten. Mit separaten Anfragen kann der Agent GitHub verbinden,
auf Coolify bereitstellen oder ein Deployment diagnostizieren. Probiere ihn
zuerst mit einer einzigen App aus.

Nutze danach `DEPLOY_NOTES.md`, um
[die App vom Agent auf Coolify bereitstellen zu lassen](../docs/de/builder/04-deploy-on-coolify.md),
auf dem separaten Deployment-Host deines Teams. Bei der Alternative mit
einem Host schickst du Repository, Branch und Notizen stattdessen an den Admin.

Nutzt die App Replits eingebaute KI („Replit managed“), stellt der Skill sie
auf deinen eigenen Anbieter-Schlüssel um und fragt, welchen Anbieter du nutzen
willst. Wähle ihn vorher mit
[Einen KI-Anbieter für deine App wählen](../docs/de/builder/ai-providers.md).

Wenn du dem empfohlenen automatisierten Ablauf zum ersten Mal folgst, schließe
die [GitHub-Einrichtung](../README.de.md#hier-starten-zuerst-github-einrichten) ab,
bevor du in Replit loslegst.

1. Wähle auf `https://replit.com` in der linken Seitenleiste **Library**, dann
   den Tab **Projects**, und klicke auf die Projektkarte deiner App, um sie im
   Project Editor zu öffnen. Wird sie bereits genutzt, lass die
   veröffentlichte Version weiterlaufen und arbeite auf einem Branch oder in
   einer Kopie. Sichere Datenbank und hochgeladene Dateien separat: Eine Kopie
   des Codes ist keine Datensicherung.
2. Öffne die [Skill-Datei](coolify-ready/SKILL.md) und kopiere den unveränderten
   Text ab dem ersten `---`. Lege in Replit unter **Files** die Datei
   `.agents/skills/coolify-ready/SKILL.md` an, bei Bedarf samt Ordnern, und füge
   den Text ein. Der Pfad beginnt im obersten Projektordner, auf derselben Ebene
   wie etwa `replit.md`. Ersetze eine vorhandene `replit.md` nicht.
3. Kopiere eine der folgenden Anfragen in den **Agent**-Chat der App. Findet
   der Agent den Skill nicht, bitte ihn, `.agents/skills/coolify-ready/SKILL.md`
   zu öffnen und vor Änderungen zu bestätigen, dass er die Datei gelesen hat.
   Kannst du die Datei nicht anlegen, füge den Skill-Text zusammen mit der Anfrage
   in den Chat ein. Das gilt dann nur für dieses Gespräch.
4. Prüfe die Vorschläge des Agenten, bevor du Änderungen an Anmeldung,
   gespeicherten Daten oder Hosting freigibst. Öffne danach `DEPLOY_NOTES.md`.
   Darin steht, was du in Coolify anlegen und eintragen musst, welche Daten noch
   umzuziehen sind und was der Agent tatsächlich prüfen konnte. Speichere die
   Datei beim App-Code, aber ohne geheime Werte.

**Bestehende App**

> Nutze den Skill `coolify-ready`, um diese bestehende App vorzubereiten. Sag mir
> zuerst, wovon sie abhängt und ob ich vor Änderungen etwas entscheiden muss.
> Die App soll in Replit weiter funktionieren. Ändere die veröffentlichte App nicht.

**Neue App** (nachdem du ihr Projekt über **Library** → **Projects** geöffnet hast)

> Nutze beim Erstellen dieser App den Skill `coolify-ready`. Die App soll mit
> Replit Run und in Coolify laufen. Frag mich, bevor du einen kostenpflichtigen
> Dienst auswählst oder änderst, wie sich Menschen anmelden oder wo ihre Daten
> gespeichert werden. Veröffentliche die App noch nicht und stell sie noch nicht bereit.

Für mehrere Projekte bleibt `replit-skill/coolify-ready/SKILL.md` in diesem
Repository die Quelldatei. In Replit kannst du ihn einmalig in deinen Workspace
importieren: Wähle im Agent-Chat **+** → **Use a skill**, füge
die öffentliche Adresse dieses Ordners aus deinem Browser ein (zum Beispiel
`https://github.com/<kit-owner>/replit2coolify/tree/main/replit-skill/coolify-ready`;
`<kit-owner>` stellt dieses Kit bereit), wähle **Preview skills** und dann **Import**
([Agent Skills](https://docs.replit.com/features/agent/skills)). Wer
Workspace-Skills verwalten darf, hängt vom Tarif ab
([Agent customization](https://docs.replit.com/features/agent/agent-customization)).
Replit nutzt außerdem eine [`replit.md` im Projektordner](https://docs.replit.com/features/project-setup/replit-dot-md)
als Projektkontext. Für diese wiederverwendbare Anleitung ist der Skill-Ordner
vorgesehen. Wenn du die Datei per Kopieren einrichtest, brauchst du dafür weder
GitHub noch ChatGPT.
