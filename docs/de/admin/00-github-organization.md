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

## Anlegen privater Repositorys erlauben (empfohlen)

1. Erlaube Mitgliedern unter **Organization settings → Member privileges**,
   **private** Repositorys anzulegen. **⚠️ Prüfen:** Welche Optionen dein
   GitHub-Tarif bietet, steht in der
   [GitHub-Anleitung zum Anlegen von Repositorys](https://docs.github.com/de/organizations/managing-organization-settings/restricting-repository-creation-in-your-organization).
2. Lass den Builder mit seinem eigenen Konto prüfen, dass er beim Anlegen
   eines Repositorys die Organisation als **Owner** und **Private** wählen kann.
3. Installiere die Coolify GitHub App in [Schritt 3](03-github-app.md) für
   **All repositories** in dieser eigenen Organisation. So sind auch neue
   private Repositorys ohne einzelne Admin-Freigabe pro App verfügbar.

<details>
<summary>Alternative: Der Admin legt private Repositorys an</summary>

Erlaubt die Organisationsrichtlinie Mitgliedern nicht, private Repositorys
anzulegen, erstelle pro App eines. Gib dem Builder **Write**-Zugriff, direkt
oder über ein Team. Prüfe, dass er eine eventuelle weitere Einladung angenommen
hat, und schick ihm die URL zum Verbinden in Replit. Mach ihn nicht zum **Owner**,
nur damit er pushen kann. Bei dieser Alternative braucht jedes neue Repository
den Admin.

</details>

## Angaben an den Builder weitergeben

Nenne dem Builder den genauen Namen der Organisation, die er als **Owner**
auswählen soll. Zum Beispiel: „Wähle `family-apps` als Eigentümer und lege
für deine erste App das private Repository `recipes` an.“ Wenn stattdessen
du die Repositorys anlegst, schick ihm die URL des zugewiesenen Repositorys.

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
