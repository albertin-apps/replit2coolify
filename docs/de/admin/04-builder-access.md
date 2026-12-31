# 4. Builder-Zugriff

[English](../../admin/04-builder-access.md) · [Admin-Checkliste](README.md)

Muss der Builder neue Apps anlegen oder nur vorhandene aktualisieren?
Wähle den [Serveraufbau](01-server-and-coolify.md) vor der Einladung. Für
selbstständige Builder empfehlen wir getrennte Hosts. Ein Host mit Einrichtung
durch den Admin ist die Alternative. In beiden Fällen stellt Coolify bei
aktiviertem **Auto deploy** die App nach einem Push in den konfigurierten
Branch erneut bereit.

## Empfohlen: Der Builder legt Apps auf einem separaten Deployment-Host an

1. Lege ein eigenes Team an und wechsle dorthin. Ein Team besitzt seine
   Ressourcen selbst und erbt weder Server noch Git-Zugangsdaten des
   Standardteams. Prüfe, dass der [validierte Deployment-Server](01-server-and-coolify.md)
   dem Team gehört. Richte SSH-Zugangsdaten, [GitHub-App-Quelle](03-github-app.md),
   Projekt und Umgebung in diesem Team ein. Nutze die Installation für
   **All repositories** der eigenen Organisation. So brauchen neue private
   Repositorys keine einzelne Freigabe pro App.
2. Lade den Builder unter **Teams → Members → Invite** als **Member** ein.
   **⚠️ Prüfen:** Je nach Version gibt es eine E-Mail (SMTP erforderlich) oder
   einen Einladungslink. Member dürfen standardmäßig nur lesen. Damit der Builder
   private Apps selbst anlegen kann, gewähre in diesem eigenen Team **teamweites
   Write**. Damit darf er in der Umgebung schreiben, Apps auf dem regulären
   Deployment-Server anlegen und die GitHub-App-Quelle des Teams nutzen.
   Prüfe für (erneute) Deployments, ob **Deploy** wirksam ist (in dieser
   Version schließt Write Deploy ein). Mit Write kann der Builder auch
   Secrets der Teamressourcen lesen. Halte andere Apps und Zugangsdaten
   aus diesem Team heraus.
3. Bitte den Builder, die Einladung anzunehmen, sich mit seinem Konto anzumelden
   und zum genannten Team zu wechseln. Er soll Umgebung, verfügbaren Server und
   privates Repository auswählen, eine Test-App anlegen und die Prüfungen unten
   durchführen. Prüfe, dass sein Member-Konto weder Instanzeinstellungen ändern
   noch Server verwalten kann.

<details>
<summary>⚠️ Prüfen: Serverauswahl, erste App und engere Berechtigungen</summary>

Berechtigungen am 31.12.2026 im Quellcode von Coolify v4.7.13 geprüft.
Gleiche [Serverauswahl](https://github.com/coollabsio/coolify/blob/v4.7.13/app/Policies/ServerPolicy.php)
und [Nutzung von Zugangsdaten](https://github.com/coollabsio/coolify/blob/v4.7.13/app/Policies/ResourceCreatePolicy.php)
mit deiner Version ab.

- Für `localhost` sind Admin-Rechte zur Platzierung nötig. Projektbezogenes
  Write macht ihn für reguläre Builder nicht verfügbar.
- Ein normaler Server erfordert teamweites Write **oder** Write auf einer
  Ressource, die bereits darauf läuft. Projektbezogenes Write allein reicht
  auf einem leeren Server nicht. Ist teamweites Write zu weitreichend, lege
  als Admin die ersten Ressourcen an und vergib gezielten Zugriff für den
  Betrieb (einschließlich Deploy). Auch mit Platzierungsrecht braucht die Auswahl
  einer GitHub App des Teams für eine neue Ressource teamweites Write. Der
  Betrieb einer vorhandenen App mit unveränderter Quelle ist etwas anderes.
- Vergib kein **Owner/Admin** im Standardteam (root). Diese Rollen dürfen die
  selbst gehostete Instanz verwalten. Admins eines separaten Teams haben diese
  Instanzrechte nicht, können aber Server und Zugangsdaten ihres Teams verwalten.
  Das ist keine eingeschränkte App-Rolle.
- Server fehlt? Prüfe aktives Team, Zuordnung und Registrierung, SSH und
  Validierung, **Builds only**, dann das Platzierungsrecht. Gib nicht allein
  wegen einer leeren Liste mehr Rechte. Siehe [Fehlerhilfe](../builder/troubleshooting.md).

</details>

## Alternative: Der Admin legt jede App auf einem Host an

Der Builder schickt dir Repository (`<org>/recipes`), Branch und
Deployment-Notizen. Als Admin des Standardteams:

1. **⚠️ Prüfen:** Wähle im Projekt **+ New → Git Repository (with GitHub App)**,
   dann das validierte Ziel `localhost` und das Repository.
2. Prüfe die Build-Einstellungen unten und setze die Domain.
3. Trage Umgebungsvariablen und Secrets ein, die dir der Builder über einen
   **vertraulichen Kanal** schickt, niemals in einem öffentlich geteilten Chat.
4. Führe die Deployment-Prüfungen unten durch und schick dem Builder den Link.

Der Builder braucht keinen Coolify-Zugriff. Jede neue App wartet auf den Admin.
[API-Automatisierung](06-api-automation.md) ist optional und gibt dem Builder keinen selbstständigen Zugriff.

## Build-Checkliste (für die Person, die die App anlegt)

Der [Replit-Skill](../../../replit-skill/README.de.md) soll jedes Repository so
vorbereiten, dass diese Standardeinstellungen funktionieren. Prüfe Folgendes:

- **Build pack:** Für die meisten Node-/Python-Apps reicht das automatische
  Standard-Build-Pack von Coolify (Nixpacks oder in neueren Versionen
  Railpack). Verwende **Dockerfile**, wenn das Repository eines enthält.
  ⚠️ Prüfe, welche Build-Packs deine Version anbietet.
- **Port:** „Ports Exposes“ stimmt mit dem Port überein, auf dem die App
  lauscht. Der Skill sollte den Port im Repository dokumentieren, häufig ist
  es `3000`, `5000` oder `8080`. Die App muss auf `0.0.0.0` lauschen, nicht auf
  `localhost`.
- **Domain:** `https://<name>.apps.example.com`.
- **Umgebungsvariablen:** Alle Werte, die die App aus Replit **Secrets** bezogen
  hat, musst du in Coolify erneut eingeben. Replit Secrets werden **nicht**
  zu GitHub kopiert und dürfen dort auch nicht landen.
- **Datenbanken:** Hat die App die integrierte Replit-Datenbank/Postgres
  verwendet, lege in Coolify eine Datenbank an (**+ New → Database**) und
  setze `DATABASE_URL`. Die Datenmigration ist ein eigener, manueller Schritt.
- **Auto deploy:** Prüfe, dass es für die App und den vorgesehenen Branch aktiv ist.

## Beide Wege prüfen

1. Prüfe, dass das Ziel für Deployments validiert ist und die GitHub App das
   Repository lesen kann. Richte Laufzeit-Secrets, persistente Volumes und
   Datenbankzugriff vor dem Deployment ein. Sichere [App-Daten separat](05-operations.md#backups):
   Ein Coolify-Backup enthält keine App-Daten.
2. Stelle eine Test-App bereit. Öffne ihre URL und prüfe, dass DNS auf den
   Deployment-Host zeigt und HTTPS gültig ist.
3. Pushe eine sichtbare Änderung in den konfigurierten Branch. Prüfe den neuen
   Eintrag unter **Deployments** und die aktualisierte Seite unter derselben URL.

<details>
<summary>Live-Test mit Builder: Coolify v4.7.13, 31.12.2026</summary>

Der Builder legte ein privates Repository in der Organisation an. Nach
Aktualisieren des GitHub-App-Assistenten erschien es in der Auswahl. Eine
Test-App lief mit HTTPS auf einem separaten Deployment-Host. Ein GitHub-Push
löste ein neues Deployment aus. Die geprüften Änderungen an Instanzeinstellungen
und Serververwaltung waren dem Builder nicht erlaubt.

**Für die erste echte App noch offen:** erster Push aus dem Replit-Git-Bereich,
Vorbereitung mit dem Skill, Docker-Build und erstes Deployment.

</details>

Weiter: [Betrieb](05-operations.md)
