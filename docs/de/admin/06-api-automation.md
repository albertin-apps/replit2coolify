# 6. (Optional, für Fortgeschrittene) Neue Apps mit der Coolify-API anlegen

[English](../../admin/06-api-automation.md) · [Admin-Checkliste](README.md)

> **Optionale Admin-Automatisierung.** Beim empfohlenen [Builder-Zugriff](04-builder-access.md)
> nutzt der Builder das Dashboard und braucht keinen API-Token. API-Aufrufe
> brauchen zusätzlich Token-Rechte und umgehen die Rechte des Kontos nicht.
> Die Beispiele sind **Vorlagen zum Anpassen, keine fertig getestete Lösung**.
> Gleiche jede Anfrage zuerst mit dem API-Abschnitt der offiziellen
> Dokumentation ab (<https://coolify.io/docs>).

## Was sich automatisieren lässt

Coolify hat eine REST-API (`https://coolify.example.com/api/v1/...`, Authentifizierung
mit Bearer-Token). Damit kannst du unter anderem:

- Server, Projekte und GitHub-App-Quellen auflisten,
- **eine Anwendung aus einem privaten Repository per GitHub App anlegen**
  (`POST /api/v1/applications/private-github-app`),
- Umgebungsvariablen für eine Anwendung setzen,
- ein Deployment auslösen (`GET`/`POST /api/v1/deploy?uuid=...`).

Offizielle Dokumentation zum Endpunkt zum Anlegen einer Anwendung:
<https://coolify.io/docs/api/endpoints/applications/create-private-github-app-application>

## 1. API aktivieren und Token erstellen

1. Stelle sicher, dass der API-Zugriff in den Coolify-Instanzeinstellungen aktiviert ist
   (in manchen Versionen gibt es dafür einen Schalter auf Instanzebene).
   ⚠️ Prüfe, wo er in deiner Version zu finden ist.
2. Öffne **Keys & Tokens → API tokens** und erstelle einen Token.
   - **⚠️ Prüfen (Quellcode v4.7.13):** Der Endpunkt für private GitHub-App-Repos
     braucht einen Token mit **write** (für Deployments auch **deploy**).
     Das Konto hinter dem Token braucht weiterhin Write in der Umgebung,
     das Platzierungsrecht auf dem Server und teamweites Write für die
     GitHub-Quelle. Für `localhost` gilt weiterhin das Admin-Platzierungsrecht.
   - Verwende **root** nicht für Automatisierungen. Vergib nur die nötigen Rechte.
   - Beschränke den Token auf das Team, dem das Projekt gehört.
3. Speichere den Token ausschließlich in einem Secret-Speicher (zum Beispiel als
   GitHub Actions Secret). Committe ihn nie.

## 2. IDs einmalig ermitteln

```bash
export COOLIFY_URL="https://coolify.example.com"
export COOLIFY_TOKEN="<paste token; do not commit>"

curl -s -H "Authorization: Bearer $COOLIFY_TOKEN" "$COOLIFY_URL/api/v1/servers"     | jq '.[] | {uuid, name}'
curl -s -H "Authorization: Bearer $COOLIFY_TOKEN" "$COOLIFY_URL/api/v1/projects"    | jq '.[] | {uuid, name}'
curl -s -H "Authorization: Bearer $COOLIFY_TOKEN" "$COOLIFY_URL/api/v1/github-apps" | jq '.[] | {uuid, name}'
```

⚠️ Prüfe, ob `/api/v1/github-apps` in deiner Version verfügbar ist. Falls nicht,
steht die UUID der GitHub App in ihrer URL im Dashboard (**Sources → deine App**).

## 3. App für ein Repository anlegen (Vorlage)

```bash
REPO="family-apps/recipes"          # owner/name on GitHub
NAME="${REPO#*/}"                   # "recipes"

curl -s -X POST "$COOLIFY_URL/api/v1/applications/private-github-app" \
  -H "Authorization: Bearer $COOLIFY_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<JSON
{
  "project_uuid":     "$PROJECT_UUID",
  "server_uuid":      "$SERVER_UUID",
  "environment_name": "production",
  "github_app_uuid":  "$GITHUB_APP_UUID",
  "git_repository":   "$REPO",
  "git_branch":       "main",
  "build_pack":       "nixpacks",
  "ports_exposes":    "3000",
  "name":             "$NAME",
  "domains":          "https://$NAME.apps.example.com",
  "instant_deploy":   true
}
JSON
```

⚠️ Gleiche jeden Feldnamen und die zulässigen Werte mit der Dokumentation des
Endpunkts ab. Achte besonders auf `build_pack`, `domains` und
`environment_name` im Vergleich zu `environment_uuid`. Zwischen den
Coolify-4.x-Versionen gab es hier Änderungen.

Was ein produktiv eingesetztes Skript berücksichtigen muss:

- **Idempotenz:** Liste zuerst die vorhandenen Anwendungen auf (`GET /api/v1/applications`)
  und überspringe Repositorys mit vorhandener Anwendung, um Duplikate zu vermeiden.
- **Port:** Lies ihn aus einer Datei im Repository, falls der
  [Replit-Skill](../../../replit-skill/README.de.md) dort eine hinterlegt, statt
  `3000` fest einzutragen.
- **Secrets:** Die API kann Umgebungsvariablen setzen, aber die *Werte* musst du
  weiterhin vom Builder bekommen. Speichere sie nicht im Repository und trage
  sie nicht in Workflow-Eingaben ein, die protokolliert werden.

## 4. Auslösung einrichten (eine Variante auswählen)

**a) Manuell per Schaltfläche: GitHub Actions `workflow_dispatch` (für die
Automatisierung empfohlen).** Lege ein privates `ops`-Repository in der
Organisation an. Erstelle dort einen Workflow mit einer Eingabe (`repo`).
Klicke auf **Run workflow** und gib `family-apps/recipes` ein. Das kann auch
der Builder übernehmen. Der Job führt dann das obige Skript aus. Er verwendet `COOLIFY_URL`,
`COOLIFY_TOKEN`, `PROJECT_UUID`, `SERVER_UUID` und `GITHUB_APP_UUID`, die als
**Organisations- oder Repository-Secrets** gespeichert sind.

```yaml
# .github/workflows/add-app.yml (outline)
on:
  workflow_dispatch:
    inputs:
      repo: { description: "owner/name of the repo to deploy", required: true }
jobs:
  add:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: ./scripts/add-app.sh "${{ inputs.repo }}"
        env:
          COOLIFY_URL:     ${{ secrets.COOLIFY_URL }}
          COOLIFY_TOKEN:   ${{ secrets.COOLIFY_TOKEN }}
          PROJECT_UUID:    ${{ secrets.PROJECT_UUID }}
          SERVER_UUID:     ${{ secrets.SERVER_UUID }}
          GITHUB_APP_UUID: ${{ secrets.GITHUB_APP_UUID }}
```

Voraussetzung: Von GitHub gehostete Runner müssen deine Coolify-URL über HTTPS
erreichen können. Für einen Heimserver hinter NAT brauchst du einen Tunnel
oder einen selbst gehosteten Runner.

**b) Vollautomatisch: auf „repository created“ reagieren.** Ein
Organisations-Webhook (oder ein zeitgesteuerter Workflow, der die Repositorys
der Organisation auflistet) kann dasselbe Skript für jedes neue Repository
aufrufen. Das erfordert mehr Einrichtung und legt auch Apps für Repositorys
an, die noch nicht bereit sind. Für Builder ohne technischen Hintergrund ist
das daher nicht empfehlenswert.

## Lohnt sich das?

Wenn ein Builder nur ein paar Apps im Monat erstellt, wahrscheinlich nicht.
Option A oder B unter [Builder-Zugriff](04-builder-access.md) ist einfacher
und erleichtert die Fehlersuche. Automatisiere erst, wenn der manuelle Schritt
eindeutig zum Engpass wird.
