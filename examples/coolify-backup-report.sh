#!/usr/bin/env bash
set -euo pipefail

fail() { printf '%s\n' "$*" >&2; exit 1; }

if ! command -v curl >/dev/null || ! command -v jq >/dev/null; then
  fail 'Install curl and jq first.'
fi
base=${COOLIFY_URL:-}
base=${base%/}
[[ $base =~ ^https://[a-zA-Z0-9.-]+(:[0-9]+)?$ ]] ||
  fail 'Set COOLIFY_URL to the trusted Coolify HTTPS origin, without a path.'
[[ -n ${COOLIFY_BACKUP_TOKEN:-} && $COOLIFY_BACKUP_TOKEN != *[[:space:]]* ]] ||
  fail 'Set COOLIFY_BACKUP_TOKEN from your secret store.'

api() {
  curl --disable --fail --silent --show-error --max-time 60 --proto '=https' \
    --header @<(printf 'Authorization: Bearer %s\n' "$COOLIFY_BACKUP_TOKEN") \
    --header 'Accept: application/json' "$base/api/v1$1" ||
    fail "Coolify GET $1 failed; check API access, token scope and version."
}

databases=$(api /databases | jq -ce '
  if type == "array" and all(.[]; (.uuid | strings | test("^[a-zA-Z0-9-]+$")) and (.name | type == "string"))
  then map({uuid, name}) else error("Unexpected database list") end')
if [[ $databases == '[]' ]]; then
  echo 'No databases visible to this token.'
  exit 0
fi

results=$(while IFS= read -r database; do
  uuid=$(jq -er '.uuid' <<< "$database")
  api "/databases/$uuid/backups" | jq -ce --argjson database "$database" '
    if type == "array" and all(.[]; (.enabled | type == "boolean") and
      (.frequency | type == "string") and (.executions | type == "array"))
    then {
      database: $database,
      schedules: map({
        enabled, frequency,
        last_started_at: (.executions[0].created_at // .last_execution_at // null),
        last_status: (.executions[0].status // null)
      })
    }
    else error("Unexpected backup schedule list") end' || exit 1
done < <(jq -c '.[]' <<< "$databases"))
jq -s '.' <<< "$results"
