# 4. Builder-Zugriff

[English](../../admin/04-builder-access.md) · [Admin-Checkliste](README.md)

Entscheide, wer eine neue App in Coolify anlegt (**„add new app“**). Diese
Entscheidung betrifft nur das erstmalige Anlegen jeder App. Danach führen
Pushes in den konfigurierten Branch bei aktiviertem **Auto deploy** zur erneuten
Bereitstellung.

## Option A: Der Admin legt jede App an (am einfachsten für den Builder)

Der Builder schickt dir eine Nachricht wie „Neues Repository:
`family-apps/recipes`“. Dann gehst du so vor:

1. **Project → + New → Private Repository (with GitHub App)** → Repository auswählen.
2. Prüfe die Build-Einstellungen anhand der Checkliste unten und setze die Domain.
3. Trage alle Umgebungsvariablen und Secrets ein, die dir der Builder über einen
   **vertraulichen Kanal** schickt, niemals in einem öffentlich geteilten Chat.
4. Stelle die App bereit und schick dem Builder den Link.

Vorteil: Der Builder braucht keinen Coolify-Zugriff. Nachteil: Jede neue App
wartet auf dich. Wird der Aufwand zu groß, siehe [API-Automatisierung](06-api-automation.md).

## Option B: Den Builder als Coolify-Teammitglied einladen

1. Öffne in Coolify **Teams → Members → Invite** und gib die E-Mail-Adresse
   des Builders ein. Je nach Einrichtung schickt Coolify eine Einladung per
   E-Mail (dafür muss E-Mail/SMTP in den Coolify-Einstellungen eingerichtet
   sein) oder zeigt einen **Einladungslink**, den du selbst verschicken kannst.
   ⚠️ Prüfe den genauen Einladungsablauf für deine Version.
2. Wähle eine Rolle. Laut der offiziellen Dokumentation zu den Rollen
   (<https://coolify.io/docs/core/team/roles-and-permissions>):
   - **Member** hat standardmäßig nur Lesezugriff auf Teamressourcen. Du kannst
     Zugriff auf bestimmte Projekte, Umgebungen oder Ressourcen gewähren.
   - **Admin** kann Ressourcen bereitstellen und betreiben, Server und
     Zugangsdaten verwalten und **Members** und **Admins** einladen.
   - **Owner** bestimmt zusätzlich, wer sonst noch **Owner** sein darf.
3. Empfehlung für Builder ohne technischen Hintergrund:
   - Lege ein eigenes **Projekt** an (zum Beispiel `Family apps`) und weise
     dem Builder die Rolle **Member** mit Zugriff auf dieses Projekt zu.
     So kann er dort Apps anlegen und bereitstellen, ohne Server oder
     Instanzeinstellungen zu ändern. ⚠️ Prüfe, ob deine Coolify-Version
     den projektbezogenen Zugriff für **Members** unterstützt und die
     gewährte Berechtigung das Anlegen von Anwendungen erlaubt. Falls nicht,
     richte ein **separates Team** ein, in dem der Builder **Admin** ist.
     Teile dort nur die GitHub-Quelle und den Server, die für ihn bestimmt sind.
   - Vergib keine **Admin**- oder **Owner**-Rolle im **Standardteam (root)**.
     Bei selbst gehostetem Coolify können Admins und Owners des Standardteams
     Einstellungen für die gesamte Instanz ändern.

Vorteil: Der Builder kann vollständig selbstständig arbeiten. Nachteil: Ein
weiteres Konto und eine weitere Oberfläche. Die
[Builder-Anleitung](../builder/README.md) erklärt die Coolify-Schritte in
einfacher Sprache.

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
- **Auto deploy:** Mit einer GitHub App als Quelle standardmäßig aktiviert.
  Lass die Einstellung eingeschaltet.

Weiter: [Betrieb](05-operations.md)
