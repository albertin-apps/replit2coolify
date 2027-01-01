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
| **1. Gemeinsame GitHub-Organisation (empfohlen)** | Installiere die GitHub App in der eigenen Organisation (zum Beispiel `family-apps`) mit **All repositories**. | **Keine einzelne Freigabe.** Bei neuen Repositorys musst du die Auswahl eventuell aktualisieren (⚠️ Prüfen). | Builder, die regelmäßig neue Apps erstellen |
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

Nutze für selbstständige Builder das eigene Builder-Team, bei der Alternative
mit vom Admin angelegten `localhost`-Apps das Standardteam. Registriere dort
die Quelle. Neue Teams erben keine GitHub Apps oder SSH-Zugangsdaten anderer Teams.
**⚠️ Prüfen:** In v4.7.13 braucht ein Member teamweites **Write**, um für eine
neue Ressource eine GitHub App des Teams zu wählen. Eine vorhandene App mit
unveränderter Quelle zu aktualisieren ist etwas anderes. Siehe [Builder-Zugriff](04-builder-access.md).

### Den Dialog New GitHub App ausfüllen

1. Öffne im Coolify-Team, das die Apps bereitstellen soll, **Sources → + Add → GitHub App**.
   Damit öffnest du den Dialog **New GitHub App**.
2. Fülle die Felder unten aus. Die Kästchen unter **Use this App for** legen
   zusätzliche Berechtigungen und Webhook-Ereignisse auf der nächsten Seite fest.
   Für Deployments aus privaten Repositorys und Benachrichtigungen bei einem Push
   brauchst du keines der beiden Kästchen.

   | Feld | Was du auswählst und warum |
   |---|---|
   | **Name** (Pflichtfeld) | Gib einen leicht erkennbaren Namen ein, zum Beispiel `github-example-org`. Damit findest du die Quelle in Coolify wieder. Bei der Registrierung prüft GitHub separat, ob der App-Name noch frei ist. |
   | **Organization** | Gib für den empfohlenen Weg den Kurznamen aus Schritt 0 ein, zum Beispiel `example-org` aus `https://github.com/example-org`, nicht den Anzeigenamen oder die vollständige URL. So öffnet Coolify die Registrierung für diese Organisation. Melde dich auf GitHub als Organisationsinhaber oder GitHub-App-Manager an. Lass das Feld nur leer, wenn du die App für das persönliche Konto registrieren willst, mit dem du bei GitHub angemeldet bist. |
   | **System wide** | Lass das Kästchen leer. Das aktuelle Coolify-Team kann die Quelle auch so nutzen. Auf einer selbst betriebenen Coolify-Instanz macht ein Häkchen die Quelle für alle Teams verfügbar. Aktiviere es nicht, wenn andere Teams keine Apps aus den Repositorys bereitstellen sollen, auf die diese Installation zugreifen kann. |
   | **Pull request previews** | Entferne das Häkchen für dieses Kit, auch wenn es schon gesetzt ist. Eine Vorschau baut den Code aus einem Pull Request und führt ihn getrennt von der laufenden App aus, meist unter einer Testadresse. Für automatische Deployments nach einem Push ist sie nicht nötig. Erlaube keine öffentlichen Vorschauen, wenn das Repository öffentlich ist oder Beiträge aus Forks annimmt: Sonst könnte fremder Code auf deinem Server laufen. Wenn du Vorschauen brauchst, wähle in der Anwendung **Repository members only** und nutze eigene Zugangsdaten und Testdaten. Siehe [GitHub-Vorschau-Deployments](https://coolify.io/docs/applications/sources/github/preview-deploy). |
   | **GitHub Actions runners** | Lass das Kästchen leer. Damit könnten GitHub-Actions-Workflows Aufträge auf deinen eigenen Build-Servern ausführen. Für Build und Deployment über Coolify ist das nicht nötig. Diese Funktion braucht eine Organisation, zusätzliche Berechtigungen und eingerichtete Build-Server. Aktiviere sie nur für vertrauenswürdige private Repositorys. Siehe [GitHub Actions runners](https://coolify.io/docs/core/infrastructure/servers/github-actions-runners). |
   | **Self-hosted / Enterprise GitHub** | Lass den Abschnitt bei GitHub.com geschlossen und unverändert, auch wenn du Coolify selbst betreibst. Er ist für einen eigenen GitHub Enterprise Server gedacht und legt dessen Web- und API-Adressen sowie SSH-Benutzer und -Port für Git fest. Nutze dafür die [Anleitung zur manuellen Installation](https://coolify.io/docs/applications/sources/github/app). |

3. Klicke auf **Continue**. Dadurch entsteht eine Quelle in Coolify, die noch
   keinen Zugriff auf Repositorys hat.

### Die App registrieren und installieren

1. Wähle unter **Automated installation** einen **Webhook endpoint**, den GitHub
   erreichen kann. Nutze den Endpunkt der Instanz, wenn das Dashboard erreichbar
   ist, oder einen eigenen öffentlichen Endpunkt bei einem Tunnel oder
   Reverse-Proxy. Gib nur die Basis-URL ein, etwa `https://coolify.example.com`,
   ohne `/webhooks`. Wenn Coolify **No public endpoint** meldet, richte zuerst die
   Erreichbarkeit ein. Eine manuelle Registrierung macht einen unerreichbaren
   Webhook nicht erreichbar.
2. Prüfe die Berechtigungen, bevor du auf **Register with GitHub** klickst.
   Wähle für dieses Kit **Do not update pull requests** und lass die Runner
   ausgeschaltet. Wähle **Do not create GitHub deployments**, wenn Coolify
   den Deployment-Status nicht an GitHub melden muss. Deployments in Coolify
   bleiben weiterhin möglich.
3. Prüfe auf dem GitHub-Formular vor dem Absenden, welches Konto angezeigt
   wird. Für eine Organisation muss dort der eingegebene Kurzname stehen.
   Siehst du stattdessen ein persönliches Konto, halte an und prüfe Organisation
   und GitHub-Rolle. Bestätige einen verfügbaren App-Namen und klicke auf
   **Create GitHub App**. GitHub leitet dich zurück zu Coolify, das die
   erzeugten Zugangsdaten speichert.
4. Wähle zurück unter **Sources** die Schaltfläche **Install repositories**
   (in manchen Versionen **Install Repositories on GitHub**). Wähle auf GitHub
   die vorgesehene Organisation und prüfe die angeforderten Berechtigungen:
   - **All repositories**: Passt zu einer eigenen Organisation, die nur diese Apps
     enthält, wenn auch künftige Repositorys ohne einzelne Freigabe erscheinen
     sollen. Die Installation kann auch andere Repositorys lesen, falls du sie
     später in dieser Organisation anlegst.
   - **Only select repositories**: Wähle diese Option für eine Organisation mit
     unterschiedlichen Projekten oder wenn du den Zugriff enger begrenzen
     willst. Wähle jetzt die Test- oder App-Repositorys aus und gib jedes neue
     Repository einzeln frei.
   - Beim persönlichen Konto bestätigt der Builder den Zugriff wie unten beschrieben.
5. Klicke auf **Install** und kehre zu Coolify zurück. Öffne die Quelle unter
   **Sources**. Sie sollte eine Installation für den erwarteten Eigentümer und
   Optionen zur Repository-Verwaltung anzeigen, keine Aufforderung zum
   Abschließen der Installation. Prüfe, ob ein freigegebenes privates Repository
   bei der App-Auswahl erscheint. Teste danach unter [Verbindung testen](#verbindung-testen),
   dass Coolify den Code klonen kann und ein Push ein neues Deployment auslöst.

⚠️ Prüfen: Beschriftungen und Voreinstellungen variieren je nach Coolify-Version.
Wenn dein Bildschirm anders aussieht, prüfe die
[offizielle Anleitung](https://coolify.io/docs/applications/sources/github/app) und
die auf GitHub angezeigten Berechtigungen. Der Zugriff auf Repositorys kann
funktionieren, obwohl GitHub den Webhook nicht erreicht und automatische
Deployments ausbleiben.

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
2. **⚠️ Prüfen:** Wähle in v4.7.13 **+ New → Git Repository (with GitHub App)**,
   dann ein Test-Repository, und starte das Deployment.
3. Prüfe, ob **Auto deploy** aktiviert ist. Pushe eine kleine Änderung in den
   konfigurierten Branch und prüfe, ob Coolify von selbst ein neues Deployment
   startet.

Weiter: [Builder-Zugriff](04-builder-access.md)
