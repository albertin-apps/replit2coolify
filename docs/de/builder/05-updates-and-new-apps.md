# Schritt 5: Updates und neue Apps

[English](../../builder/05-updates-and-new-apps.md) · [← Zur Übersicht](README.md)

Das ist deine **Routine im Alltag**, sobald die App eingerichtet ist.

---

## Eine eingerichtete App aktualisieren

```mermaid
flowchart LR
    A[App auf Replit ändern] --> B[Mit Run testen]
    B --> C[Commit und Push]
    C --> D[Coolify stellt die App automatisch erneut bereit]
    D --> E[Live-Website prüfen]
```

1. **Ändere die App** ganz normal in Replit, mit dem Agent oder von Hand.
   Öffne das Projekt über <https://replit.com> → **Library** → **Projects**
   → Projektkarte deiner App.
2. **Teste** sie mit **Run** im Project Editor.
3. **Sende die Änderungen an GitHub:**
   1. Wähle im Project Editor **Tools** und dann **Git** unter **Setup**.
   2. Schreibe eine kurze Nachricht zu den Änderungen, etwa `Add a search box`.
   3. Prüfe die Änderungen auf geheime Werte und klicke auf **Commit**.
   4. Prüfe vor **Push** das vereinbarte `owner/repo` und den Branch, von
      dem Coolify bereitstellt. Halte an, wenn das Ziel abweicht
      *(Bezeichnungen können abweichen)*.
4. **Warte ein paar Minuten.** Bei aktiviertem Auto Deploy erkennt Coolify
   neuen Code auf dem konfigurierten GitHub-Branch, baut die App und
   tauscht sie gegen die neue Version aus. Du musst dich nicht anmelden.
5. **Prüfe die Live-Website**, etwa `https://myapp.example.com`. Lade die
   Seite bei Bedarf neu.

<details>
<summary>Was du über Updates wissen solltest</summary>

- **Änderungen müssen auf den für die Bereitstellung verwendeten Branch
  gepusht werden.** Was du in Replit speicherst, aber nicht pushst, bleibt
  dort. Wenn die Live-Website unverändert ist, prüfe, ob du auf **Push**
  geklickt und den richtigen Branch verwendet hast.
- **Kleine, häufige Pushes sind besser** als ein riesiger. Wenn etwas
  schiefläuft, lässt sich die Ursache leichter finden.
- **Der Replit Agent kann automatisch Commits anlegen** (Replit speichert
  „checkpoints“). Diese Commits müssen trotzdem **gepusht** werden. Eine
  Zahl neben **Push** zeigt meist wartende Commits an *(kann abweichen)*.
- **Neue Secrets:** Wenn du oder der Agent im Replit-Werkzeug **Secrets** ein neues Secret
  anlegt, etwa einen API-Schlüssel, füge es **auch in Coolify** unter
  **Environment Variables** hinzu oder bitte den Admin darum. Klicke dann
  auf **Redeploy** oder **Restart**. Coolify sieht Replits Secrets nicht.
- **Ist ein Update schiefgelaufen?** Kehre mit Replits Rollback- oder
  Checkpoint-Funktion zu einem funktionierenden Stand zurück. Prüfe die
  Änderungen und das Ziel vor dem nächsten **Push**. Wenn Auto Deploy
  aktiviert ist, stellt Coolify die App erneut bereit.

</details>

### Prüfen, ob ein Update bereitgestellt wurde

Öffne in Coolify die App und klicke auf **Deployments**. Der neueste Eintrag
sollte deine Commit-Nachricht und einen Status wie **Finished** zeigen. Bei
**Failed** folge den Hinweisen in
[Schritt 4, Abschnitt 6](04-deploy-on-coolify.md#6-app-bereitstellen)
(„Wenn das Deployment fehlschlägt“).

---

## Eine ganz neue App starten

Jede neue App braucht ihre eigene Einrichtung, aber mit der Zeit geht es
schneller. Dazu gehört tatsächlich **ein neues privates Repository pro App**.
Das ist ein einziges Formular im Git-Bereich von Replit
([Schritt 2, Abschnitt 3](02-connect-replit-to-github.md#3-repository-auf-github-erstellen-oder-verbinden)),
einmal pro App.

<details>
<summary>Warum jedes Mal ein neues Repository, und lässt sich das automatisieren?</summary>

Coolify stellt pro App ein Repository mit einem Branch bereit, und ein
Replit-Projekt ist mit einem Repository verbunden. Ein Repository pro App
sorgt dafür, dass Fehler oder Verlauf einer App keine andere betreffen.

- **Keine neuen Berechtigungen jedes Mal:** Hat der Admin die GitHub App von
  Coolify für **All repositories** der Organisation installiert, brauchen
  neue Repositories keinen weiteren Berechtigungsschritt (⚠️ Prüfen mit dem
  Admin).
- **Der Admin kann es für dich anlegen** und dir die URL schicken; du
  verbindest es dann in Schritt 2, statt es anzulegen.
- **Automatisierung** (Admin-Skript, Vorlagen, mehrere Apps in einem
  Repository) ist möglich, verursacht aber an anderer Stelle Aufwand. ChatGPT
  und Replits MCP-Server können das GitHub-Repository nicht für dich anlegen.
  Wenn dein Admin zustimmt, legst du es mit einem `gh`-Befehl in Replits Shell
  an; siehe
  [Optionale Helfer](optional-helpers.md#a4-ein-neues-repository-anlegen-nur-wenn-dein-admin-zustimmt).
  Siehe auch [Alternativen](../alternatives.md#ein-repository-pro-app).

</details>


1. **Bevor du Replit öffnest**, prüfe das vorgesehene GitHub-Konto und die
   Organisation. Vereinbare mit dem Admin das genaue `owner/repo`, den
   Branch und wer das private Repository anlegt. Kläre das Erstellungsrecht
   oder den Schreibzugriff ([Schritt 1](01-create-github-account.md)).
2. **Baue in Replit** und erwähne gleich in der ersten Anfrage an den Agent,
   dass die App auf Coolify laufen wird
   ([Schritt 3, „Neue Apps“](03-make-app-coolify-ready.md#neue-apps-von-grund-auf)).
3. **Verbinde Replit mit GitHub** und erstelle oder verbinde das
   vereinbarte **private Repository** ([Schritt 2](02-connect-replit-to-github.md)).
   Prüfe Replits Berechtigung und kontrolliere Owner und Branch vor dem Push.
4. **Kläre mit dem Admin, ob Coolify bereit ist**, einschließlich der
   Berechtigung der separaten Coolify GitHub App für das neue Repository.
   Bei einem Host gib die Angaben an den Admin weiter. Hat er einen separaten
   Deployment-Host für dein Team eingerichtet, [lege die App dort an](04-deploy-on-coolify.md).
   Ein Push fügt die App nicht in Coolify hinzu.

Danach gilt die Update-Routine von oben.

### Eine bestehende Replit-App umziehen

Bestätige Zugriff und Repository wie in Schritt 1. Führe dann die Schritte
2, 3 und 4 für diese App aus. Lasse die alte Replit-Version weiterlaufen,
bis die Coolify-Version zuverlässig funktioniert. Dann:

- Frage den Admin, wie sich **Daten** (Benutzerkonten, gespeicherte
  Datensätze, hochgeladene Dateien) aus Replit übernehmen lassen.
- Sobald alles funktioniert, kannst du das Deployment auf Replit stoppen.
  So bezahlst du nicht doppelt für das Hosting.

> **Lösche nicht das Replit-Projekt.** Dort baust du die App weiter. Nur
> das Replit-*Hosting* (Replit „Deployments“) wird überflüssig.

---

## Merksatz

> **In Replit ändern → mit Run testen → Commit → Push → ein paar Minuten
> warten → Live-Website prüfen.**
