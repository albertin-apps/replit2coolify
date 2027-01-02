# 5. Betrieb: Limits, Backups, Updates

[English](../../admin/05-operations.md) · [Admin-Checkliste](README.md)

Wer ohne technischen Hintergrund viele kleine Apps erstellt, wird auch mal
auf Probleme stoßen. Ein paar einfache Vorkehrungen halten den Server stabil.

## Ressourcenlimits

- Jede Anwendung hat einen Bereich **Resource Limits**, in dem du CPU- und
  RAM-Nutzung begrenzen kannst. Setze einen niedrigen Standardwert (zum
  Beispiel **512 MB RAM** für eine kleine Web-App), damit eine App mit
  übermäßigem Ressourcenverbrauch den Server nicht lahmlegt. Erhöhe das Limit
  bei Bedarf pro App. ⚠️ Prüfe den Namen des Bereichs in deiner Coolify-Version.
- Builds brauchen viel Arbeitsspeicher. Wenn Deployments mit
  Out-of-Memory-Fehlern scheitern, richte Swap ein oder erhöhe den RAM, bevor
  du einen Fehler in der App vermutest.
- Behalte den freien Speicherplatz im Blick: Alte Images und der Build-Cache
  sammeln sich an. Coolify bietet Einstellungen zum Löschen nicht verwendeter
  Docker-Images auf dem Server. Sieh in den Servereinstellungen nach und lass
  die automatische Bereinigung aktiviert. ⚠️ Prüfen.
- Lösche Apps, die der Builder nicht mehr nutzt. In Coolify erinnert dich
  kein Abrechnungslimit daran.

## Backups

1. **Sichere Coolifys Instanzdatenbank** (Projekte, Einstellungen, Quellen).
   **⚠️ Prüfen:** Wo die Backup-Option in deiner Version steht.
2. **Sichere App-Datenbanken und persistente Volumes separat.** Das
   Instanzbackup enthält sie nicht.
3. **Bewahre verschlüsselte Kopien außerhalb des Hosts auf.** Halte den
   passenden `APP_KEY` aus `/data/coolify/source/.env` und die Zugangsdaten
   für die Wiederherstellung sicher und getrennt vom Backup-Archiv.
   Secrets und Datenbank-Dumps gehören nie in Git.
4. **Teste die Wiederherstellung aus dem externen Speicher** auf einem
   separaten Host. Nutze den passenden Schlüssel und prüfe, dass Coolify
   wiederhergestellte Werte entschlüsseln kann und dass sich App-Datenbanken
   und Volume-Inhalte separat wiederherstellen lassen.

<details>
<summary>Backup-Speicher und Zugangsdaten zur Wiederherstellung</summary>

**⚠️ Prüfen:** Von Coolify verwaltete Datenbanken bieten unter **Backups**
zeitgesteuerte Sicherungen. Ein externes S3-kompatibles Ziel richtest du
unter **S3 storages** im Team ein. Nutze für persistente Volumes (etwa
Uploads) ein Sicherungswerkzeug oder exportiere Anbieter-Snapshots in
einen verschlüsselten externen Speicher.

Bewahre eine verschlüsselte Kopie von `.env` in einem externen Speicher
für Secrets mit beschränktem Zugriff auf. Hinterlege dort auch Zugänge zum
Backup-Speicher, Entschlüsselungsschlüssel und nötige SSH-Zugangsdaten.
Prüfe, dass berechtigte Admins darauf zugreifen können, wenn der alte Host
ausfällt. Siehe [Coolifys Anleitung zur Wiederherstellung](https://coolify.io/docs/core/backup-and-recovery/instance-restore).

Ein Infrastruktur- oder Konfigurations-Repository und der App-Code auf
GitHub helfen beim Neuaufbau, ersetzen aber kein Backup der Coolify-Datenbank
oder der App-Daten.

</details>

### Optional: Backup-Übersicht per API

1. Erstelle im zu prüfenden Team unter **Keys & Tokens → API Tokens** ein
   kurzlebiges Token nur mit **read**. Wiederhole das bei Bedarf pro Team.
   ⚠️ Prüfen: Der Quellcode von v4.7.13 stellt `GET /api/v1/databases` und
   `GET /api/v1/databases/{uuid}/backups` mit dieser Berechtigung und
   Datenbankzugriff bereit; das Skript wurde nicht an einer laufenden Instanz getestet.
2. Setze `COOLIFY_URL` auf die vertrauenswürdige HTTPS-Adresse (z. B.
   `https://coolify.example.com`) und lade `COOLIFY_BACKUP_TOKEN` aus deinem
   Secret-Speicher in die Shell-Umgebung. Führe mit Bash, curl und jq im
   Kit-Hauptordner `bash examples/coolify-backup-report.sh` aus
   ([Skript](../../../examples/coolify-backup-report.sh)).
3. Prüfe die `schedules`-Listen: Leer heißt kein Zeitplan, `enabled: false`
   heißt deaktiviert. `last_started_at` und `last_status` zeigen den letzten
   erfassten Versuch (`null` heißt unbekannt). Erfasst werden eigenständige
   Coolify-Datenbanken im Team, keine Volume- oder Instanz-Backups. Ob sich
   ein Backup wiederherstellen lässt, prüfst du weiterhin manuell auf einem
   Wegwerfziel. Widerrufe das Token danach unter **API Tokens**.

## Eine bestehende Installation umziehen

Nutze die Schritte für eine Neuinstallation nicht auf einem Host mit laufenden
Apps. Prüfe vor dem Wechsel Coolifys separate Anleitungen zum
[Wiederherstellen der Instanz](https://coolify.io/docs/core/backup-and-recovery/instance-restore)
und zum [Umzug von Apps](https://coolify.io/docs/applications/operations/migrate-between-instances)
für deine Version und deinen Aufbau. Plane Datenkopie, Test-Wiederherstellung,
Umschaltung und Rückweg, bevor du DNS änderst oder den alten Controller ersetzt.
Lass die alte Umgebung bestehen, bis die neue geprüft ist.

## Updates

- Coolify kann sich über das Dashboard aktualisieren, auf Wunsch auch
  automatisch (siehe Instanzeinstellungen). Lies vor größeren Versionssprüngen
  die Release Notes. Coolify entwickelt sich schnell weiter.
- Halte das Betriebssystem aktuell (`unattended-upgrades` unter Debian/Ubuntu
  oder ein entsprechendes Werkzeug).

## Monitoring und Benachrichtigungen

- Verbinde unter **Notifications** E-Mail, Discord, Telegram oder einen
  ähnlichen Kanal, damit du (und auf Wunsch der Builder) von fehlgeschlagenen
  Deployments und Backups erfährst. ⚠️ Prüfe die verfügbaren Kanäle.
- Optional: Aktiviere Servermetriken (Sentinel), um CPU- und RAM-Nutzung pro
  Server zu sehen.

## KI-Nutzung: Wer zahlt, und Schlüssel pro App

Replits eingebaute KI („Replit managed“) wird über das Replit-Konto abgerechnet
und funktioniert auf Coolify nicht. Apps mit KI-Funktionen brauchen einen
eigenen Anbieter-Schlüssel ([Builder-Anleitung](../builder/ai-providers.md)).

- Vereinbart, wer die KI-Nutzung jeder App bezahlt: das eigene API-Konto des
  Builders oder ein gemeinsames Konto, das du verwaltest. Ein Chat-Abo für
  ChatGPT, Claude oder Grok deckt keine API-Nutzung ab.
- Nutze einen Schlüssel pro App mit Ausgabenlimit oder Budget beim Anbieter.
  So siehst du die Kosten jeder App und kannst einen Schlüssel widerrufen,
  ohne andere zu stören.
- Schlüssel liegen nur in Coolifys Umgebungsvariablen und in Replit Secrets.
  Gehört dir das Anbieterkonto, trage den Schlüssel selbst in Coolify ein,
  statt ihn per Chat zu erhalten.

## Grundlegende Sicherheitsmaßnahmen

- Verwende SSH-Schlüssel, deaktiviere die SSH-Anmeldung per Passwort und
  betreibe eine Firewall, die nur die Ports 22/80/443 zulässt.
- Kopiere niemals API-Tokens, `.env`-Inhalte oder Server-IP-Adressen in
  öffentliche Issues, Chats oder dieses Repository.
- Erkläre dem Builder, dass Secrets als Umgebungsvariablen in Coolify gehören,
  nie in den Code. Das steht auch in der Builder-Anleitung.

Weiter (optional): [API-Automatisierung](06-api-automation.md)
