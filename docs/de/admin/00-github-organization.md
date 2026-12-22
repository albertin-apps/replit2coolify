# 0. GitHub-Organisation und Übergabe an den Builder

[English](../../admin/00-github-organization.md) · [Admin-Checkliste](README.md)

Beginne hier, bevor du den Server einrichtest oder Replit mit GitHub verbindest.
Wir empfehlen eine eigene Organisation im Tarif **GitHub Free**, der die privaten
App-Repositorys des Builders gehören. Der Builder meldet sich weiterhin mit
seinem persönlichen GitHub-Konto an. Wenn die App-Repositorys in einer
Organisation liegen, kannst du ohne gemeinsame Zugangsdaten helfen und musst
später nicht jedes neue Repository einzeln für Coolify freigeben.

## Organisation erstellen oder wiederverwenden

1. Melde dich als Admin mit **deinem eigenen** GitHub-Konto an. Öffne
   **Your profile picture → Your organizations → New organization → Free plan**.
   Wähle einen freien Namen, zum Beispiel `family-apps`, oder verwende eine
   bestehende Free-Organisation, die dir gehört und nur diesem Zweck dient.
   Lass andere Repositorys außerhalb dieser Organisation: In
   [Schritt 3](03-github-app.md) gibst du Coolify über **All repositories**
   Zugriff auf alle Repositorys darin.
2. Bitte den Builder um den Benutzernamen seines persönlichen GitHub-Kontos.
   Hat er noch keins, schick ihm jetzt [Builder-Schritt 1](../builder/01-create-github-account.md).
   Öffne in der Organisation **People → Invite member** und lade den Builder
   per Benutzername oder E-Mail als **Member** ein, nicht als **Owner**.
3. Bitte den Builder, die Einladung mit diesem Konto anzunehmen. Prüfe unter
   **People**, ob der Builder als aktiver **Member** geführt wird und die Einladung
   nicht mehr aussteht.

## Festlegen, wer die privaten Repositorys anlegt

- **Der Builder legt sie an:** Prüfe unter **Organization settings → Member privileges**,
  ob Mitglieder **private** Repositorys anlegen dürfen. Prüfe gemeinsam mit dem
  Builder, ob er mit seinem Konto beim Anlegen eines privaten Repositorys auf
  GitHub die Organisation als **Owner** auswählen kann.
- **Der Admin legt sie an:** Wenn die Organisationsrichtlinie Mitgliedern das
  Anlegen privater Repositorys nicht erlaubt, lege für jede App ein privates
  Repository an und gib dem Builder **Write**-Zugriff darauf, entweder direkt
  oder über ein Team. Prüfe, ob der Builder gegebenenfalls eine weitere Einladung
  angenommen hat und den gewünschten Zugriff hat. Gib ihm die Repository-URL,
  damit er das vorhandene Repository mit Replit verbindet, statt ein neues
  anzulegen. Mach den Builder nicht zum **Owner**, nur damit er Code pushen kann.

## Angaben an den Builder weitergeben

Nenne dem Builder den genauen Namen der Organisation, die er als **Owner**
auswählen soll (zum Beispiel `family-apps`), wer die privaten Repositorys anlegt
und die URL jedes bereits angelegten Repositorys. Zum Beispiel: „Wähle
`family-apps` als Eigentümer. Ich lege die privaten Repositorys an. Verbinde
deine erste App mit `https://github.com/family-apps/recipes`.“

In diesem Schritt prüfst du nur die GitHub-Mitgliedschaft und die
Repository-Berechtigungen. Wenn der Builder
[später Replit autorisiert](../builder/02-connect-replit-to-github.md), prüfe,
ob die OAuth-Richtlinie der Organisation den Zugriff erlaubt. Falls GitHub
eine Genehmigung verlangt, kann ein **Owner** der Organisation die Anfrage unter
**Organization settings → Third-party access** prüfen. Die GitHub App für
Coolify installierst und testest du separat in [Admin-Schritt 3](03-github-app.md).

## Optional: ein persönliches Konto als Repository-Eigentümer

Wenn ihr keine gemeinsame Organisation nutzen wollt, vereinbart ausdrücklich,
dass die privaten Repositorys dem persönlichen Konto des Builders gehören.
Bestätige den genauen GitHub-Benutzernamen und bitte den Builder, ihn als
**Owner** auszuwählen. Die Optionen für persönliche Konten in
[Schritt 3](03-github-app.md) erklären die Vor- und Nachteile sowie die
Freigabe. Weitere Möglichkeiten findest du in den
[Workflow-Alternativen](../alternatives.md).

Weiter: [Server und Coolify-Installation](01-server-and-coolify.md)
