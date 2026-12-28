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

Was du sichern solltest, in absteigender Reihenfolge:

1. **`/data/coolify/source/.env`**: vertrauliche Werte zur Wiederherstellung
   von Coolify (siehe Installationsanleitung).
2. **Anwendungsdatenbanken**, die in Coolify angelegt wurden: Jede Datenbank
   hat den Tab **Backups** für zeitgesteuerte Backups, optional in einem
   S3-kompatiblen Speicher. Richte unter **S3 storages** im Team ein Ziel
   außerhalb des Servers ein (ein beliebiger S3-kompatibler Anbieter genügt).
3. **Coolifys eigene Datenbank** (Projekte, Einstellungen, Quellen): In den
   Instanzeinstellungen gibt es dafür eine Backup-Option. ⚠️ Prüfe in deiner
   Version, wo sie steht und wie sie heißt.
4. **Persistente Volumes** der Apps (Uploads usw.): Datenbank-Backups decken
   sie nicht ab. Verwende Snapshots deines Serveranbieters oder ein Werkzeug
   zum Sichern von Volumes.

Der **Code selbst** liegt sicher auf GitHub. Das ist einer der Hauptgründe,
weshalb dieses Kit GitHub als Zwischenschritt nutzt.

Teste die Wiederherstellung mindestens einmal. Erst dann weißt du, ob das
Backup funktioniert.

Das Coolify-Instanzbackup enthält keine App-Datenbanken oder persistenten
Volumes. Sichere sie separat und teste ihre Wiederherstellung.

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

## Grundlegende Sicherheitsmaßnahmen

- Verwende SSH-Schlüssel, deaktiviere die SSH-Anmeldung per Passwort und
  betreibe eine Firewall, die nur die Ports 22/80/443 zulässt.
- Kopiere niemals API-Tokens, `.env`-Inhalte oder Server-IP-Adressen in
  öffentliche Issues, Chats oder dieses Repository.
- Erkläre dem Builder, dass Secrets als Umgebungsvariablen in Coolify gehören,
  nie in den Code. Das steht auch in der Builder-Anleitung.

Weiter (optional): [API-Automatisierung](06-api-automation.md)
