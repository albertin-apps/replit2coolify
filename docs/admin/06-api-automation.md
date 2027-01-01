# 6. (Optional, advanced) Automating "add new app" with the Coolify API

[Deutsch](../de/admin/06-api-automation.md) · [Admin checklist](README.md)

> **Optional admin automation.** The recommended [builder self-service](04-builder-access.md)
> uses the dashboard and needs no API token. API calls also require token
> permissions; they don't bypass the user's access.
> Everything below is an **outline to adapt, not a tested product**.
> Check each request against the API section of the official docs
> (<https://coolify.io/docs>) first.

## What can be automated

Coolify has a REST API (`https://coolify.example.com/api/v1/...`, bearer-token auth).
Among other things it can:

- list servers, projects and GitHub App sources,
- **create an application from a private repo via a GitHub App**
  (`POST /api/v1/applications/private-github-app`),
- set environment variables on an application,
- trigger a deployment (`GET`/`POST /api/v1/deploy?uuid=...`).

Official endpoint page for app creation:
<https://coolify.io/docs/api/endpoints/applications/create-private-github-app-application>

## 1. Enable the API and create a token

1. Make sure API access is enabled in Coolify's instance settings (it's an instance-level
   toggle in some versions). ⚠️ Verify the location for your version.
2. Open **Keys & Tokens → API tokens** and create a token.
   - **⚠️ Verify (v4.7.13 source):** the private GitHub App endpoint needs a
     token with **write** (and **deploy** if deploying). The user behind the
     token still needs environment Write, permission to place the app on the
     server, and team-wide Write to use the GitHub source. `localhost` still
     requires admin placement permission.
   - Don't use **root** for automation. Grant the least permission that works.
   - Scope it to the team that owns the project.
3. Store it only in a secret store (for example GitHub Actions secrets). Never commit it.

## 2. Collect the IDs once

```bash
export COOLIFY_URL="https://coolify.example.com"
export COOLIFY_TOKEN="<paste token; do not commit>"

curl -s -H "Authorization: Bearer $COOLIFY_TOKEN" "$COOLIFY_URL/api/v1/servers"     | jq '.[] | {uuid, name}'
curl -s -H "Authorization: Bearer $COOLIFY_TOKEN" "$COOLIFY_URL/api/v1/projects"    | jq '.[] | {uuid, name}'
curl -s -H "Authorization: Bearer $COOLIFY_TOKEN" "$COOLIFY_URL/api/v1/github-apps" | jq '.[] | {uuid, name}'
```

⚠️ Verify that `/api/v1/github-apps` exists in your version. If it doesn't, the GitHub App's
UUID is shown in its URL in the dashboard (**Sources → your app**).

## 3. Create an app for a repo (outline)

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

⚠️ Verify every field name and allowed value (especially `build_pack`, `domains` and
`environment_name` vs `environment_uuid`) against the endpoint page. They have changed
across Coolify 4.x releases.

Things a real script must handle:

- **Idempotency:** list existing applications first (`GET /api/v1/applications`) and skip
  repos that already have one, or you'll create duplicates.
- **Port:** read it from a file the [Replit skill](../../replit-skill/README.md) leaves in
  the repo, if it does, rather than hard-coding `3000`.
- **Secrets:** the API can set environment variables, but the *values* still have to come
  from the builder. Don't put them in the repo or in workflow inputs that get logged.

## 4. Wiring it up (pick one)

**a) Manual button: GitHub Actions `workflow_dispatch` (recommended if you automate).**
Create a private `ops` repo in the organization containing a workflow with one input
(`repo`). The builder (or you) clicks **Run workflow**, types `family-apps/recipes`, and the
job runs the script above using `COOLIFY_URL`, `COOLIFY_TOKEN`, `PROJECT_UUID`,
`SERVER_UUID` and `GITHUB_APP_UUID` stored as **organization or repo secrets**.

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

Requirement: GitHub-hosted runners must be able to reach your Coolify URL over HTTPS. A home
server behind NAT needs a tunnel or a self-hosted runner.

**b) Fully automatic: react to "repository created".** An organization webhook (or a
scheduled workflow that lists org repos) can call the same script for every new repo.
This is more moving parts and creates apps for repos that aren't ready yet, so it isn't
recommended for a non-engineer's workflow.

## Is this worth it?

For one builder making a few apps a month: probably not. Option A or B in
[Builder access](04-builder-access.md) is simpler and easier to debug. Automate when the
manual step is clearly the bottleneck.
