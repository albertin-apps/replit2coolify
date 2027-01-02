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

1. Installiere oder aktualisiere den [Skill](../../../replit-skill/README.de.md).
   Richte das [GitHub-Token](optional-helpers.md#a4-ein-privates-repository-anlegen)
   und das [Coolify-Token](04-deploy-on-coolify.md#schnellweg-replit-agent-stellt-die-app-bereit)
   nur für die noch offenen Schritte ein.
2. Sage im Replit-**Agent**: **„Bring diese App zu Coolify.“** Der Agent
   prüft den Stand und fragt, bevor er die App vorbereitet (Schritt 3),
   das private Repository verbindet und pusht (Schritt 2) und die App
   konfiguriert und bereitstellt (Schritt 4).
3. Bei einem Fehler hält der Agent an und erklärt, wo du weitermachst.
   Passt eine Etappe nicht, nutze die einzelnen Anleitungen unten. Prüfe die
   App, bevor du den Besucherverkehr umleitest oder die alte Version abschaltest.

Jede neue App braucht ihre eigene Einrichtung, aber mit der Zeit geht es
schneller. Dazu gehört **ein neues privates Repository pro App**. Beim
empfohlenen Weg legst du oder der Replit Agent Repository und Coolify-App an.

<details>
<summary>Warum jedes Mal ein neues Repository, und lässt sich das automatisieren?</summary>

Coolify stellt pro App ein Repository mit einem Branch bereit, und ein
Replit-Projekt ist mit einem Repository verbunden. Ein Repository pro App
sorgt dafür, dass Fehler oder Verlauf einer App keine andere betreffen.

- **Keine einzelne Coolify-Freigabe pro App:** Die GitHub-App-Installation
  deckt **All repositories** in der eigenen Organisation ab.
- **Alternative:** Legt der Admin das Repository an, verbinde die URL aus
  seiner Nachricht in Schritt 2, statt ein neues Repository anzulegen.
- **Automatisierung** (Admin-Skript, Vorlagen, mehrere Apps in einem
  Repository) ist möglich, verursacht aber an anderer Stelle Aufwand. ChatGPT
  und Replits MCP-Server können das GitHub-Repository nicht für dich anlegen.
  Statt des Git-Bereichs kannst du `gh` in Replits Shell nutzen. Siehe
  [Optionale Helfer](optional-helpers.md#a4-ein-privates-repository-anlegen).
  Siehe auch [Alternativen](../alternatives.md#ein-repository-pro-app).

</details>


1. **Bevor du Replit öffnest**, nutze dein verifiziertes GitHub-Konto, die
   vereinbarte Organisation und den vorgesehenen Branch. Die Berechtigung
   zum Anlegen privater Repositorys hast du in [Schritt 1](01-create-github-account.md) geprüft.
2. **Baue in Replit** und erwähne gleich in der ersten Anfrage an den Agent,
   dass die App auf Coolify laufen wird
   ([Schritt 3, „Neue Apps“](03-make-app-coolify-ready.md#neue-apps-von-grund-auf)).
3. **Verbinde Replit mit GitHub** und erstelle ein **privates Repository**
   in der Organisation oder verbinde ein vom Admin zugewiesenes Repo
   ([Schritt 2](02-connect-replit-to-github.md)). Prüfe Replits Berechtigung
   und kontrolliere Owner und Branch vor dem Push.
4. **Lege die App in Coolify an**: in deinem Team auf dem separaten
   Deployment-Host ([Schritt 4](04-deploy-on-coolify.md)). Bei der Alternative
   mit einem Host schickst du Repository,
   Branch und Deployment-Notizen an den Admin.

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
