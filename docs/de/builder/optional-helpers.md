# Optionale Helfer: `gh` in Replit und der Cloud-Browser von ChatGPT

[English](../../builder/optional-helpers.md) · [← Zurück zur Übersicht](README.md)

Du brauchst keinen der beiden. Die [fünf Schritte](README.md#die-schritte)
funktionieren auch ohne sie. Sie sparen Zeit, wenn du den Grundablauf
kennst:

| Helfer | Wofür | Status |
|---|---|---|
| [A. GitHub CLI (`gh`) in der Replit-Shell](#a-github-cli-gh-in-der-replit-shell) | Prüfen, ob ein Repository existiert und deinen letzten Push enthält; ein neues Repository anlegen | Optional, empfohlen |
| [B. Der Cloud-Browser von ChatGPT](#b-der-cloud-browser-von-chatgpt-für-coolify-formulare) | Coolify-Formulare ausfüllen, während du zusiehst | Optional, nur unter Aufsicht |

Sprich dich vorher mit deinem Admin ab. Andere Werkzeuge, etwa Replits
MCP-Server oder die Fernsteuerung deines Browsers, stehen unter
[Alternativen](../alternatives.md#7-optionale-hilfswerkzeuge-vorher-entscheiden)
und werden für diesen Ablauf nicht empfohlen.

> **Füge niemals** ein Token, Passwort, einen 2FA- oder Wiederherstellungscode
> in ChatGPT, den Replit-Agent-Chat, eine Datei oder einen Screenshot ein.

---

## A. GitHub CLI (`gh`) in der Replit-Shell

`gh` ist das Kommandozeilen-Werkzeug von GitHub. Du tippst einen kurzen Befehl
in Replits **Shell** und erhältst Antworten auf Fragen wie „Gibt es dieses
Repository, und ist mein letzter Push angekommen?“ Dein ChatGPT-Coach kann dir
den genauen Befehl geben und das Ergebnis mit dir lesen. Ausführen kann
ChatGPT ihn nicht; es hat keine Shell.

<details>
<summary>Warum ein Token, und warum so vorsichtig?</summary>

`gh` braucht einen Nachweis, dass es für dich handeln darf. Am sichersten ist
ein **Fine-grained Personal Access Token**: ein passwortähnlicher Schlüssel,
der nur für die gewählte Organisation, Repositorys und Berechtigungen gilt und
abläuft ([GitHub: Fine-grained Tokens](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens)).

Du bewahrst es im Werkzeug **Secrets** von Replit auf, damit es nie im Code
steht. Replit stellt Secrets dem Projekt als Umgebungsvariablen bereit, und
`gh` liest ein Token automatisch aus der Variablen `GH_TOKEN`
([Replit: Secrets](https://docs.replit.com/core-concepts/project-editor/app-setup/secrets),
[`gh`-Umgebung](https://cli.github.com/manual/gh_help_environment)).

Der Haken: Laut Replit sehen eingeladene Mitwirkende die Werte von Secrets,
und alles, was im Projekt läuft, auch der Code deiner App und der Replit Agent,
kann Umgebungsvariablen lesen. Gib dem Token nur die Berechtigungen unten,
eine kurze Laufzeit, und lösche es, sobald du es nicht mehr brauchst.

</details>

### A1. Ein Nur-Lese-Token erstellen (Repositorys und Pushes prüfen)

1. Wähle auf `https://github.com` dein Profilbild (oben rechts) →
   **Settings** → **Developer settings** (unten in der linken Seitenleiste) →
   **Personal access tokens** → **Fine-grained tokens** →
   **Generate new token**.
2. Fülle aus:

   | Feld | Wert |
   |---|---|
   | **Token name** | `replit-gh-check` |
   | **Expiration** | 30 Tage oder weniger |
   | **Resource owner** | Die Organisation deines Admins, z. B. `example-org` (nicht dein persönliches Konto) |
   | **Repository access** | **Only select repositories** → das Repository deiner App, z. B. `example-org/example-app` |
   | **Permissions** → **Repository permissions** | **Contents**: **Read-only**. **Metadata: Read-only** fügt GitHub selbst hinzu. Alles andere bleibt auf **No access**. |

3. Wähle **Generate token** und kopiere das Token einmal. Du siehst es nicht
   wieder.
4. Verlangt deine Organisation eine Freigabe, steht das Token auf **pending**,
   bis dein Admin es genehmigt. Bis dahin kann es nur öffentliche Repositorys
   lesen ([GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens)).

### A2. In Replit Secrets speichern

1. Öffne auf `https://replit.com` **Library** → **Projects** → dein Projekt
   (z. B. `example-app`).
2. Öffne das Werkzeug **Secrets** (Schloss-Symbol; falls nicht sichtbar: **+**
   in der Tableiste des Editors → **Tools & files** → nach `Secrets` suchen).
3. Wähle **+ New secret**. **Key:** `GH_TOKEN`. **Value:** das Token
   einfügen. Speichern.
4. Leere deine Zwischenablage, indem du einen harmlosen Text kopierst.

### A3. Repository und letzten Push prüfen

1. Öffne die **Shell**: **+** in der Tableiste des Editors → **Tools & files**
   → nach `Shell` suchen → **Shell**
   ([Replit Shell](https://docs.replit.com/features/workspace-tools/shell)).
2. Tippe diese Befehle einzeln ein, mit deinen eigenen Namen:

   ```sh
   gh --version
   gh auth status
   gh repo view example-org/example-app --json name,visibility,defaultBranchRef,pushedAt
   gh api repos/example-org/example-app/commits/main --jq '.sha[0:7] + " " + .commit.message'
   git log -1 --oneline
   ```

3. Darauf achtest du:
   - `gh --version` zeigt eine Version. Steht dort `command not found`, ist
     `gh` in diesem Projekt nicht installiert: ⚠️ Prüfen oder diesen Helfer
     auslassen.
   - `gh auth status` meldet, dass du angemeldet bist. Das vollständige Token
     zeigt es nie an.
   - `visibility` ist `PRIVATE`, und der Branch ist `main` (oder der
     vereinbarte).
   - Kurzcode und Nachricht aus `gh api` stimmen mit `git log -1` überein.
     Dann ist dein letzter Commit auf GitHub.
4. Die **Ausgabe** kannst du deinem Coach zeigen. Prüfe vorher, dass sie kein
   Token, Passwort oder private Daten enthält.

### A4. Ein privates Repository anlegen

Nutze `gh` selbst oder lass es den Replit Agent in
[Schritt 2](02-connect-replit-to-github.md) ausführen. Dafür brauchst du ein
**eigenes**, mächtigeres Token mit kurzer Laufzeit.

1. Nutze die Organisation, in der du das Anlegen privater Repositorys in
   [Schritt 1](01-create-github-account.md) bestätigt hast. Schränkt sie den
   Token-Zugriff ein, nutze die GitHub-Website. `gh` umgeht keine Richtlinien.
2. Erstelle ein zweites Fine-grained Token wie in A1, mit diesen Änderungen:

   | Feld | Wert |
   |---|---|
   | **Token name** | `replit-gh-create` |
   | **Expiration** | 7 Tage |
   | **Repository access** | **All repositories** (ein neues Repository gibt es noch nicht, du kannst es also nicht auswählen) ⚠️ Prüfen |
   | **Repository permissions** | **Administration**: **Read and write** ([GitHub: Berechtigungen zum Anlegen von Repositorys](https://docs.github.com/en/rest/authentication/permissions-required-for-fine-grained-personal-access-tokens)) |
   | **Wenn der Agent auch pusht** | **Contents**: **Read and write**. Vergib für Workflow-Dateien keine zusätzlichen Berechtigungen; nutze bei Bedarf den manuellen Weg. |

3. Speichere es in **Secrets** als `GH_TOKEN` und ersetze damit das
   Nur-Lese-Token.
4. Nutze den Agent wie in Schritt 2 oder lege nur das Repo selbst in der **Shell** an:

   ```sh
   gh repo create example-org/example-app --private
   ```

   ([`gh repo create`](https://cli.github.com/manual/gh_repo_create)). Verbinde
   es danach im Git-Bereich von Replit wie in
   [Schritt 2](02-connect-replit-to-github.md).
5. **Nach dem Anlegen (und einem freigegebenen Push):** Lösche dieses Token auf GitHub (siehe A5) und setze bei
   Bedarf wieder das Nur-Lese-Token ein.

### A5. Das Token widerrufen

Tu das, wenn du fertig bist, wenn du nicht mehr an der App arbeitest, oder
sofort, wenn du glaubst, dass jemand anderes das Token gesehen hat.

1. Auf GitHub: Profilbild → **Settings** → **Developer settings** →
   **Personal access tokens** → **Fine-grained tokens** → neben dem Token
   **Delete** wählen und bestätigen
   ([GitHub: Token löschen](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#deleting-a-personal-access-token)).
2. In Replit: **Secrets** → `GH_TOKEN` → das Secret löschen.
3. Könnte das Token in falsche Hände geraten sein, sag deinem Admin Bescheid.
   Organisationsinhaber können die Tokens von Mitgliedern auch prüfen und
   widerrufen
   ([GitHub](https://docs.github.com/en/organizations/managing-programmatic-access-to-your-organization/reviewing-and-revoking-personal-access-tokens-in-your-organization)).

---

## B. Der Cloud-Browser von ChatGPT (für Coolify-Formulare)

Der **Cloud-Browser** von ChatGPT läuft auf einem separaten Computer und kann
auf Websites für dich klicken und tippen. Er pausiert zur Anmeldung und vor
folgenreichen Aktionen für eine Bestätigung, und du kannst jederzeit
übernehmen
([OpenAI: Cloud-Browser](https://help.openai.com/en/articles/20001280-using-cloud-browser-in-chatgpt)).
Er setzt einen unterstützten kostenpflichtigen ChatGPT-Tarif voraus. Deinen
eigenen Browser steuert er nicht.

**Nutze ihn nur für:** das Ausfüllen der Coolify-Formulare in
[Schritt 4](04-deploy-on-coolify.md), etwa Repository, Branch, Build Pack,
Port und Domain, während du zusiehst.

**Nutze ihn nie für:** Passwörter, 2FA- oder Wiederherstellungscodes, geheime
Werte oder Umgebungsvariablen mit Secrets, GitHub-Berechtigungen oder die
GitHub-App von Coolify, DNS, das Löschen von irgendetwas oder alles, was du
nicht verstehst.

### So nutzt du ihn sicher

1. Bitte deinen Coach im Chat: *„Öffne mit dem Cloud-Browser
   `https://coolify.example.com` und fülle das Formular für eine neue Anwendung
   für `example-org/example-app` auf Branch `main` aus. Halte vor dem Speichern
   an.“*
2. Kommt die Anmeldeseite von Coolify, meldest **du** dich im sicheren
   Anmeldeformular an, inklusive 2FA. Tippe Zugangsdaten nie in den Chat.
3. Verfolge jeden Schritt. Prüfe die Webadresse, bevor du den Zugriff auf eine
   Website erlaubst.
4. Bevor etwas gespeichert oder bereitgestellt wird, lies die Werte auf dem
   Bildschirm selbst und bestätige nur, wenn sie zu dem passen, was du mit
   deinem Admin vereinbart hast.
5. Öffnet er die falsche Website, verwendet er falsche Werte oder bist du
   unsicher, wähle **Stop**. Stoppen macht eine bereits ausgeführte Aktion
   eventuell nicht rückgängig; prüfe also in Coolify, bevor du es erneut
   versuchst.
6. Geheime Werte (Passwörter, API-Schlüssel, Datenbank-URLs) gibst du selbst
   ein, indem du den Browser übernimmst, oder in deinem eigenen Browser.
7. Wenn du fertig bist, meldest du dich im Cloud-Browser von Coolify ab, indem
   du seine Cookies für diese Website löschst: in ChatGPT unter **Settings** →
   **Cloud browser** ⚠️ Prüfen, wie die Bezeichnung genau lautet.

<details>
<summary>Warum nur unter Aufsicht und nur für Coolify-Formulare?</summary>

- Nach der Anmeldung bleibt die Sitzung bestehen, bis sie abläuft, und spätere
  Aufgaben können sie nutzen.
- OpenAI schreibt, dass die Schutzmaßnahmen gegen Prompt Injection
  (in einer Webseite versteckte Anweisungen) und andere Risiken „nicht jedes
  Risiko ausschließen“. Wenn du jeden Schritt beaufsichtigst, begrenzt das den
  Schaden.
- Coolify-Formulare sind risikoarm und auf dem Bildschirm leicht zu prüfen.
  GitHub-Berechtigungen, DNS und Secrets sind schwer zu prüfen und teuer
  rückgängig zu machen. Die erledigst du selbst oder bittest den Admin.
- Manche Websites sperren automatisierte Browser. Dann erledigst du den Schritt
  selbst.

</details>
