# 6. (Optional) Apps bei einem Push mit GitHub Actions anlegen

[English](../../admin/06-api-automation.md) · [Admin-Checkliste](README.md)

**Optional, vom Admin gepflegt.** Der empfohlene Builder-Weg bleibt
[Replit Agent](../builder/04-deploy-on-coolify.md#schnellweg-replit-agent-stellt-die-app-bereit).
Nutze den Workflow nur für Repositorys, die GitHub Actions bereitstellen
soll. Die API umgeht keine Coolify-Berechtigungen.

## 1. API-Zugriff und Zugangsdaten einrichten

1. Prüfe auf dem Management-Host **Instance Settings → Advanced → API and MCP →
   API access**. ⚠️ Prüfen: Beschriftung und IP-Freigabeliste können je nach
   Version abweichen. Runner und gegebenenfalls Replit-Shell müssen die API
   über vertrauenswürdiges HTTPS erreichen. Schalte die TLS-Prüfung nicht ab
   und öffne dafür keinen internen Host.
2. Nutze im Zielteam ein eigenes Automatisierungskonto mit teamweitem
   Write/Deploy, keinen Instanz-Admin. Erstelle ein kurzlebiges Token mit
   **read**, **write** und **deploy**, nie **root**. Nutze pro Team ein
   separates Token und beschränke das **Actions-Secret der Organisation**
   auf ausgewählte Repositorys. Es gehört weder in Git noch in Protokolle.
3. Ermittle im Coolify-Team Projekt, Umgebung, Deployment-Server,
   Docker-Ziel und GitHub-App-Quelle. Lege in jedem freigegebenen Repository
   die Actions-Variablen `COOLIFY_PROJECT_UUID`, `COOLIFY_ENVIRONMENT_UUID`,
   `COOLIFY_SERVER_UUID`, `COOLIFY_DESTINATION_UUID` und
   `COOLIFY_GITHUB_APP_UUID` an. Nutze den Deployment-Host, nicht `localhost`.

<details>
<summary>Berechtigungen und Risiken des Tokens</summary>

⚠️ Auf deiner Instanz prüfen. Die [Coolify-API-Doku](https://coolify.io/docs/api/endpoints/applications/create-private-github-app-application)
und der [Quellcode von v4.7.13](https://github.com/coollabsio/coolify/tree/v4.7.13)
bestätigen Endpunkte und Felder. Ein Member mit teamweitem Write kann
`read`, `write`, `deploy` und optional `read:sensitive` vergeben. Write
umfasst die zugrunde liegenden Rechte, aber das Token braucht die expliziten
API-Berechtigungen. Beim Anlegen prüft Coolify zusätzlich Write in der
Umgebung, das Recht auf dem Zielserver und teamweites Write für die
GitHub-App-Quelle. Optionen wie `include_coolify_default_variables` und
`redact_all_env_values_in_logs` brauchen Team-Admin-Rechte und bleiben im
Beispiel unverändert.

Wer Workflows in einem freigegebenen Repository ändern kann, kann das Token
auch außerhalb der Vorlage nutzen. Mit Write/Deploy kann eine geänderte App
auch ohne `read:sensitive` Geheimnisse offenlegen. Nutze ein eigenes Team für
freigegebene Apps, schütze Standardbranch und Workflow-Dateien, beschränke
Push- und Einstellungsrechte und gib das Token nur Repositorys, deren
Verantwortlichen du die Ressourcen des Teams anvertraust. Das gilt gerade
bei organisationsweitem Zugriff der GitHub App. Tausche das Token regelmäßig:
Ersetze das Actions-Secret, prüfe das neue Token und widerrufe das alte unter
**Keys & Tokens → API Tokens**. Bei Offenlegung sofort widerrufen und das
Organisations-Secret entfernen.

</details>

## 2. Workflow kopieren und Repository freischalten

1. Kopiere den [wiederverwendbaren Workflow](../../../examples/coolify-deploy.yml)
   als `.github/workflows/coolify-deploy.yml` in ein privates, vom Admin
   gepflegtes `deployment-workflows`-Repository der Organisation. Ersetze
   Coolify-HTTPS-Adresse, App-Domain und GitHub-Organisation im Beispiel.
   Nutze pro App einen freien Hostnamen mit bestehender DNS-/Proxy-Einrichtung.
   Schalte Coolifys automatisches DNS für diese Domain aus, damit die
   Zuweisung keine DNS-Einträge beim Anbieter ändert. Erlaube in den Repository-Einstellungen
   den Actions-Zugriff für Aufrufer der Organisation. Ein Organisations-Ruleset
   allein richtet diesen Push-Trigger nicht in Repositorys ein.
2. Lege in jedem freigegebenen privaten App-Repository den folgenden Aufrufer
   als `.github/workflows/deploy.yml` an. Ersetze `<org>` und
   `<reviewed-commit-sha>` durch deine Organisation und den vollen geprüften
   Commit-SHA aus dem Workflow-Repository. Das Beispiel nutzt `main`; verwende
   den Standardbranch der App. Ordne `COOLIFY_API_TOKEN` dem nur für ausgewählte
   Repositorys freigegebenen Organisations-Secret des Teams zu (bei Bedarf
   mit teambezogenem Namen). Nutze nicht `secrets: inherit`.

   ```yaml
   name: Deploy to Coolify
   on:
     push:
       branches: [main]
   permissions:
     contents: read
   jobs:
     deploy:
       uses: <org>/deployment-workflows/.github/workflows/coolify-deploy.yml@<reviewed-commit-sha>
       secrets:
         COOLIFY_API_TOKEN: ${{ secrets.COOLIFY_API_TOKEN }}
   ```

3. Pushe `Dockerfile` und `coolify.json` aus dem
   [Replit-Skill](../../../replit-skill/README.de.md) im Hauptordner.
   `coolify.json` enthält nur den internen HTTP-Port als Ganzzahl,
   z. B. `{"port":8080}`. Ohne Datei wird nichts angelegt. Der Workflow legt
   eine fehlende App an, nutzt eine passende App erneut und meldet die ID
   des eingereihten Deployments, nicht dessen Erfolg. Prüfe das Ergebnis in Coolify.

<details>
<summary>Vor der Freischaltung bei Apps mit Einstellungen oder Secrets</summary>

Der Workflow kopiert keine App-Variablen und ändert keine Einstellungen
vorhandener Apps. Braucht das erste Deployment Secrets, Volumes oder andere
Einrichtung, lege die App **vor** der Freischaltung über Agent oder das
Coolify-Dashboard an und konfiguriere sie dort. Passe spätere Port- oder
Domain-Änderungen vor dem Push über Agent oder Coolify an. App-Secrets
gehören nie in Git, `coolify.json` oder Workflow-Eingaben. Der Workflow
schaltet **Auto Deploy** für neue Apps aus. Schalte es für freigeschaltete
vorhandene Apps manuell aus, damit nur ein Push-Trigger aktiv ist. Lege
dieselbe App nicht gleichzeitig via Actions und Agent oder Dashboard an.
Dockerfiles in Unterordnern und Compose brauchen eine separate Einrichtung.

</details>

## 3. Noch offene Praxistests

Die API-Wege sind in dieser Revision **nur anhand von Quellcode und Doku
geprüft**, nicht praktisch getestet. Nutze eine private Test-App und ein
Test-Team auf v4.7.13:

1. Prüfe `gh`, `git`, `curl` und `jq` in der Replit-Shell. Lege mit dem
   freigegebenen GitHub-Token eines Builders ein privates Repo an und pushe.
   Prüfe Commit, Wiederverwendung beim zweiten Lauf und Sperre nach Widerruf.
2. Erstelle als Member das Team-Token. Prüfe Zielsuche, privates App-Anlegen,
   Port/Domain, freigegebene Variablen, Deployment und Statusabfrage. Prüfe HTTPS,
   Hauptfunktion, keine doppelte App, keine weiteren Änderungen nach Ablehnung
   oder Fehler sowie Token-Widerruf und manuellen Ausweichweg.
3. Prüfe die Diagnose mit App-Token nur mit `read`, danach mit optionalem
   `read:sensitive`, ohne geheime Daten auszugeben. Beide dürfen nicht schreiben.
   Teste die Wiederaufnahme der Kette nach erledigtem oder fehlgeschlagenem Schritt.
4. Teste den Workflow in einem freigegebenen Repo mit und ohne Manifest.
   Prüfe beim Anlegen und zweiten Push genau eine App und einen Push-Trigger
   sowie fehlenden Token-Zugriff in einem nicht freigegebenen Repo. Prüfe
   Erreichbarkeit und tatsächliches Deployment-Ergebnis in Coolify.
5. Vergleiche den [Backup-Bericht](05-operations.md#optional-backup-übersicht-per-api)
   mit der Oberfläche: kein Zeitplan, deaktiviert, erfolgreicher und
   fehlgeschlagener Versuch. Wiederherstellungen bleiben manuell.
