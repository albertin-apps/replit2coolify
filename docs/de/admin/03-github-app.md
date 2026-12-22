# 3. GitHub App und Repository-Zugriff

[English](../../admin/03-github-app.md) · [Admin-Checkliste](README.md)

Coolify liest den Code des Builders von GitHub. Am besten verbindest du die
beiden über eine **GitHub App**. Diese Integration bietet Coolify:

- Zugriff auf private Repositorys,
- eine Repository-Auswahl beim Anlegen einer App,
- **automatische Deployments bei Pushes in den konfigurierten Branch**, sofern
  aktiviert (GitHub sendet dafür einen Webhook an Coolify),
- optionale Vorschau-Deployments für Pull Requests (für dieses Kit nicht erforderlich).

Offizielle Dokumentation: <https://coolify.io/docs/applications/sources/github/app>

## Repository-Zugriff für die GitHub App festlegen

Verwende den Repository-Eigentümer, den du in [Schritt 0](00-github-organization.md)
vereinbart hast. Davon hängt ab, wo du die GitHub App installierst.

| Option | So funktioniert es | GitHub-App-Zugriff pro neuem Repository | Geeignet für |
|---|---|---|---|
| **1. Gemeinsame GitHub-Organisation (empfohlen)** | Installiere die GitHub App in der eigenen Organisation (zum Beispiel `family-apps`) mit **All repositories**. | **Kein Aufwand.** Neue Repositorys erscheinen automatisch in der Repository-Auswahl von Coolify. | Builder, die regelmäßig neue Apps erstellen |
| 2. Persönliches Konto des Builders, alle Repositorys | Der Builder installiert die GitHub App in seinem Konto mit **All repositories**. | Kein Aufwand, aber Coolify kann *alle* Repositorys des Kontos lesen, auch solche, die nichts mit den Apps zu tun haben. | Builder, die GitHub nicht anderweitig nutzen |
| 3. Persönliches Konto des Builders, ausgewählte Repositorys | Installiere die GitHub App mit **Only select repositories** und füge jedes neue Repository manuell hinzu. | Der Builder muss jedes neue Repository in seinen GitHub-Einstellungen auswählen. | Konfigurationen, bei denen nur die nötigsten Berechtigungen vergeben werden |

**Warum eine Organisation empfohlen wird:** Der Builder muss nicht für jede neue
App die GitHub-Einstellungen öffnen. Außerdem bleibt sein persönliches Konto vom
Server getrennt. Als **Owner** der Organisation kannst du bei Problemen helfen,
ohne sein Passwort zu benötigen.

**Sichtbarkeit ist kein Deployment.** Auch für ein sichtbares Repository musst
du in Coolify eine Anwendungsressource anlegen und die App zum ersten Mal
bereitstellen (siehe [Schritt 4](04-builder-access.md)). Danach löst ein Push ein
neues Deployment aus, wenn er in den konfigurierten Branch geht, **Auto deploy**
aktiviert ist und der GitHub-Webhook Coolify erreicht.

## GitHub App in Coolify erstellen

1. Öffne in Coolify **Sources → + Add → GitHub App**.
2. Gib der GitHub App einen eindeutigen Namen (zum Beispiel `coolify-family-apps`).
   - Für die Organisationsvariante gib den **Namen der Organisation** ein,
     damit die GitHub App dort registriert wird.
   - Lass **System wide** ausgeschaltet, es sei denn, andere Coolify-Teams
     sollen diese Quelle ebenfalls verwenden.
3. Wähle die automatische Installation (**automated**), klicke auf
   **Register now** und bestätige auf GitHub. GitHub leitet dich zu Coolify
   zurück. Dort werden die App-ID, die Client-Zugangsdaten, das Webhook-Secret
   und der private Schlüssel gespeichert.
4. Für die Organisation klickst du auf **Install Repositories on GitHub**,
   wählst die Organisation und **All repositories** (Option 1). Für ein
   persönliches Konto lässt du den Builder die Installation wie unten
   beschrieben bestätigen (Optionen 2 und 3).
5. Zurück in Coolify sollte die Quelle die Installation anzeigen.

Standardmäßig sind die Berechtigungen für Repository-Inhalte, Metadaten und
E-Mail schreibgeschützt. Weitere Berechtigungen braucht Coolify nur für
optionale Funktionen (Kommentare zu Pull Requests, GitHub-Deployments-Status).

⚠️ Prüfen: Die Feldnamen oben entsprechen dem aktuellen Ablauf für die
automatische Installation („automated installation“) in der offiziellen
Dokumentation zur GitHub App. Kann GitHub Coolify nicht erreichen (zum Beispiel
bei einem Heimserver hinter NAT), kommen keine Webhooks an und automatische
Deployments funktionieren nicht. Sieh dir in diesem Fall auf derselben Seite
die Anleitung zur manuellen Installation an.

## Zugriff auf Repositorys im persönlichen Konto des Builders gewähren (Optionen 2 und 3)

Nutze diesen Ablauf, wenn die Repositorys im persönlichen GitHub-Konto des
Builders statt in der gemeinsamen Organisation liegen oder er ein Repository
versehentlich im persönlichen Konto angelegt hat. **Nur der Inhaber eines
GitHub-Kontos kann eine App darin installieren.** Der Builder muss deshalb mit
seinem eigenen GitHub-Konto zustimmen. Ihr könnt das gemeinsam in einem Anruf
durchgehen.

1. **Admin:** Öffne in Coolify **Sources → deine GitHub App**. Notiere die
   öffentliche Seite der GitHub App, `https://github.com/apps/<your-app-name>`.
   (Die Schaltfläche **Install Repositories on GitHub** führt ebenfalls dorthin.)
   Schick dem Builder den Link.
2. **Builder** (mit seinem eigenen GitHub-Konto angemeldet): Öffne den Link →
   **Install** (oder **Configure**, falls schon installiert) → wähle **dein
   eigenes Konto** aus → wähle **All repositories** oder **Only select
   repositories** (bei letzterem das Repository der App auswählen) →
   **Install / Save**.
3. **Admin:** Zurück in Coolify zeigt die GitHub App eine zusätzliche Quelle
   für das Konto des Builders an. Coolify legt pro Installation eine Quelle an.
   Wähle beim Anlegen der App die Quelle aus, die zum Repository-Eigentümer passt.
4. **Nur Option 3:** Der Builder muss jedes weitere Repository unter
   **GitHub → Settings → Applications → Installed GitHub Apps** → `<your app>` → **Configure**
   hinzufügen. Sonst erscheint es nicht in Coolify. Mit einer gemeinsamen
   Organisation entfällt dieser wiederkehrende Schritt.

Alternative für gelegentliche Einzelfälle: **Übertrage** das Repository an die
Organisation (**repo Settings → Danger Zone → Transfer ownership**).
Möglicherweise musst du danach die Git-Verbindung in Replit auf die neue URL
umstellen. ⚠️ Prüfe nach der Übertragung den **Git**-Bereich in Replit.

⚠️ Prüfen: Wurde die GitHub App als privat für dein Konto oder deine Organisation
registriert, lässt GitHub die Installation nur dort zu. Um sie im persönlichen
Konto des Builders zu installieren, muss die GitHub App öffentlich sein
(„Any account“). Das lässt sich in ihren Einstellungen auf GitHub ändern.
Öffentlich bedeutet hier nur, dass andere die App *installieren* können;
Zugriff gewährt das allein nicht.

## Repository-Zugriff später ändern

In Coolify: **Sources → deine GitHub App → General → Repositories**. Das führt
dich zu GitHub, wo du die Auswahl änderst. Kehre dann zu Coolify zurück.
Eine GitHub App kann auch in mehreren Konten oder Organisationen installiert
sein; Coolify legt pro Installation eine Quelle an.

## Verbindung testen

1. Lege in Coolify ein **Project** an (zum Beispiel `Family apps`).
2. Wähle **+ New → Private Repository (with GitHub App)**, wähle ein
   Test-Repository aus und starte das Deployment.
3. Prüfe, ob **Auto deploy** aktiviert ist. Pushe eine kleine Änderung in den
   konfigurierten Branch und prüfe, ob Coolify von selbst ein neues Deployment
   startet.

Weiter: [Builder-Zugriff](04-builder-access.md)
