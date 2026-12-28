# Coolify-Konto eines Builders wiederherstellen (2FA zurücksetzen)

[English](../../admin/07-reset-builder-2fa.md) · [Admin-Checkliste](README.md)

Nur ein berechtigter Admin darf 2FA zurücksetzen. Bestätige die Identität des
Builders und die genaue Konto-E-Mail über einen vertrauenswürdigen Kanal. Frage
nie nach Passwort, Authenticator-Schlüssel, Einmal- oder Wiederherstellungscodes.

1. **Coolify-Variante prüfen.** Wende dich bei Coolify Cloud an den
   [Coolify-Support](https://coolify.io/docs/support). Die Server-Schritte unten
   gelten nur für selbst gehostetes Coolify.
2. **Zuerst ohne Serveränderung versuchen.** Ist der Builder noch angemeldet,
   kann er 2FA unter **Profile → Two-factor Authentication** neu einrichten.
   Sonst soll er die Gerätezeit prüfen und einen gespeicherten
   Wiederherstellungscode selbst eingeben. Bestätige, dass er sein Passwort oder
   seinen Identitätsanbieter noch nutzen kann. Das Zurücksetzen ändert das
   Passwort nicht, macht aber den alten Authenticator und alle Codes ungültig.
3. **Zuerst sichern.** Erstelle ein aktuelles Backup der Coolify-Instanzdatenbank
   und prüfe, dass die externe `.env`-Sicherung verfügbar ist, bevor du die
   Datenbank änderst. Siehe [Backups](05-operations.md#backups).
4. **Nur das bestätigte Konto zurücksetzen.** Nutze die Terminal-Schritte unten.
5. **Der Builder richtet 2FA sofort neu ein.** Er meldet sich in einem neuen
   privaten Browserfenster an und richtet 2FA unter **Profile → Two-factor
   Authentication** neu ein oder folgt der Aufforderung des Teams. Er bewahrt
   die neuen Wiederherstellungscodes sicher außerhalb des Servers auf und prüft
   eine erneute Anmeldung. Coolify muss nicht neu gestartet werden.

<details>
<summary>⚠️ Prüfen: Terminal-Schritte für Admins selbst gehosteter Instanzen</summary>

Prüfe die [offizielle Anleitung](https://coolify.io/docs/core/backup-and-recovery/reset-2fa)
für deine Version. Führe die Shell-Befehle per SSH auf dem Host aus, auf dem
das Dashboard läuft, nicht auf einem separaten Deployment-Host. Setze bei
Bedarf `sudo` vor die Docker-Befehle.

1. Prüfe den Container. Fahre nur bei `running` fort.

   ```
   docker inspect --format '{{.State.Status}}' coolify
   ```

2. Starte Tinker.

   ```
   docker exec -it coolify php artisan tinker
   ```

3. Gib die nächsten Anweisungen in Tinker ein, nicht in der SSH-Shell.
   Ersetze zuerst `user@example.com` durch die bestätigte Builder-E-Mail.
   Prüfe, dass ausgegebene E-Mail und ID zum richtigen Konto gehören. Bei
   `Not found` oder einem abweichenden Konto ändere nichts.

   ```
   ($user = App\Models\User::where('email', strtolower('user@example.com'))->first()) ? $user->only(['id', 'email', 'two_factor_confirmed_at']) : 'Not found';
   ```

4. Lösche 2FA nur für dieses Konto. Speichern muss `true` liefern; andernfalls
   halte an und kläre die Ursache.

   ```
   $user->two_factor_secret = null;
   $user->two_factor_recovery_codes = null;
   $user->two_factor_confirmed_at = null;
   $user->save();
   ```

5. Lade das Konto neu und prüfe, dass alle drei Felder `null` sind, ohne
   Geheimnisse anzuzeigen. Fahre nur bei `true` fort und beende Tinker dann.

   ```
   $user->refresh()->two_factor_secret === null && $user->two_factor_recovery_codes === null && $user->two_factor_confirmed_at === null;
   ```

   ```
   exit
   ```

Meldet Tinker ein unerwartetes `<`, starte Tinker neu und gib nur die
gezeigten Anweisungen ein. Siehst du weiterhin die alte 2FA-Abfrage, prüfe die
gespeicherten Felder erneut und nutze ein neues privates Fenster. Wird das
Passwort abgelehnt, nutze die normale Passwort- oder Kontowiederherstellung
beim Identitätsanbieter.

</details>
