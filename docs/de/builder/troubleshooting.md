# Fehlerbehebung

[English](../../builder/troubleshooting.md) · [← Zur Übersicht](README.md)

Funktioniert etwas nicht? Suche den passenden Abschnitt und gehe die Punkte
der Reihe nach durch. **Wenn du den Replit Agent oder den Admin um Hilfe
bittest:** Beschreibe, was du getan hast, was du erwartet hast und was
stattdessen passiert ist. Kopiere Fehlermeldungen wortgetreu.

> **Teile keine geheimen Werte.** Prüfe Logs und Screenshots vor dem Teilen
> auf Passwörter und API-Schlüssel. Wenn du sie öffentlich teilst, entferne
> auch deine echte Serveradresse.

> **💬 Frag deinen ChatGPT-Coach** *(optional)*. Beginne mit dem passenden
> Abschnitt unten. Wenn du dann noch nicht weiterkommst, nenne dem Coach
> deinen Schritt:
>
> *„Ich bin bei Schritt [Nummer] der Builder-Anleitung. Ich habe [was du
> getan hast] gemacht und [was passieren sollte] erwartet, aber [was passiert
> ist]. Hier ist die Fehlermeldung ohne geheime Werte: [einfügen].“*
>
> Der Coach erklärt und leitet an; der Replit Agent ändert den Code deiner
> App; um alles unter [Wann du den Admin fragen solltest](#wann-du-den-admin-fragen-solltest)
> kümmert sich der Admin. Entferne Passwörter, Schlüssel, Token und private
> Daten, bevor du etwas einfügst.

---

## GitHub und Replit

### Ich komme nicht in GitHub hinein oder habe mein Telefon verloren

Verwende einen **Wiederherstellungscode** aus
[Schritt 1](01-create-github-account.md#empfehlung-authenticator-app-verwenden).
Suche nach der Passworteingabe bei GitHub nach einer Option wie
**Use a recovery code** *(Bezeichnung kann abweichen)*. Ohne diese Codes
musst du GitHubs Kontowiederherstellung nutzen. Das kann mehrere Tage dauern.

### Replit meldet beim Push „authentication failed“ oder „permission denied“

Replits Berechtigung fehlt oder ist abgelaufen, oder dir fehlt der
Schreibzugriff. Das hat nichts mit der Coolify GitHub App zu tun.

1. Wähle im Project Editor **Tools** → **Git** und melde dich erneut bei GitHub an
   ([Schritt 2, Abschnitt 2](02-connect-replit-to-github.md#2-aus-replit-bei-github-anmelden-nur-beim-ersten-mal)).
2. Wenn Replit nach **pass GitHub credentials** oder **confirm for this
   session** fragt, bestätige das.
3. Prüfe Organisationsmitgliedschaft, Schreibzugriff sowie das vereinbarte
   `owner/repo` und den Branch. Versuche es danach erneut mit **Push**.

### Push wird abgelehnt, weil es auf GitHub Änderungen gibt, die mir fehlen

Jemand oder etwas hat den Code direkt auf GitHub bearbeitet, etwa eine
Datei auf der Website geändert.

1. Prüfe Remote und Branch und klicke im Git-Werkzeug auf **Pull**, um
   die Änderungen zu holen.
2. Prüfe das Ergebnis und klicke dann erneut auf **Push**.
3. Meldet Replit einen **Konflikt**, bitte den Agent: *„Git meldet beim
   Pull einen Konflikt. Bitte löse ihn und behalte meine neuesten
   Änderungen bei.“* Alternativ kannst du den Admin fragen.

### Ich habe das Repository versehentlich öffentlich gemacht

Öffne das Repository auf GitHub → **Settings** → scrolle zur **Danger Zone**
→ **Change visibility** → **Make private**. Falls das öffentliche Repository
geheime Werte (Passwörter oder API-Schlüssel) enthielt, gelten diese als
offengelegt. Erstelle beim jeweiligen Dienst neue Werte und ersetze die
alten in Replit und Coolify.

---

## Der Replit Agent

### Der Agent befolgt die Coolify-Anweisungen offenbar nicht

- Starte einen **neuen** Agent-Chat. Skills und Anleitungsdateien werden
  am Anfang eines Gesprächs eingelesen.
- Nenne den Skill ausdrücklich: *„Nutze den Skill coolify-ready.“*
- Prüfe, ob der Skill tatsächlich vorhanden ist
  ([Schritt 3](03-make-app-coolify-ready.md)): Entweder ist er unter
  im Agent-Chat unter **+** → **Use a skill** aufgeführt oder er liegt im
  Projekt genau unter
  `.agents/skills/coolify-ready/SKILL.md`. Bei einem fehlenden Punkt oder
  `skill` statt `skills` findet Replit ihn nicht.

### Der Agent möchte auf Replit bereitstellen

Lehne ab und erinnere ihn: *„Diese App wird auf Coolify gehostet, nicht
auf Replit. Richte kein Deployment auf Replit ein.“*

### Die App läuft auf Replit, aber nicht auf Coolify

Das ist das häufigste Problem. Meist liegt es an einem dieser Punkte:

- **Falscher Port:** Coolifys **Ports Exposes** stimmt nicht mit dem Port
  der App überein.
- **Fehlende Umgebungsvariable:** Ein geheimer Wert steht in Replits
  **Secrets**, wurde aber nicht in Coolify hinterlegt.
- **Replit-exklusive Funktion:** Die App verwendet noch Replits
  integrierte Datenbank, Dateispeicher oder Anmeldung. Diese Dienste
  gibt es außerhalb von Replit nicht.

Zeige dem Agent das Ende des Coolify-Protokolls (siehe unten) und bitte ihn,
diese drei Möglichkeiten zu prüfen.

### KI-Funktionen gehen nach dem Umzug nicht mehr

Die KI-Funktionen der App liefen auf Replit, scheitern aber auf Coolify oder
nach einem Schlüsselwechsel.

1. **Nutzt die App noch Replits eingebaute KI?** Von Replit verwalteter
   KI-Zugang funktioniert außerhalb von Replit nicht. Stelle auf deinen
   eigenen Schlüssel um:
   [Einen KI-Anbieter für deine App wählen](ai-providers.md).
2. **Fehlen Variablen oder sind sie falsch geschrieben?** Vergleiche Coolifys
   **Environment Variables** mit den KI-Namen in `DEPLOY_NOTES.md` (etwa
   `AI_PROVIDER`, `AI_API_KEY`, `AI_MODEL`, `AI_BASE_URL`) und stelle neu
   bereit.
3. **Prüfe das Anwendungsprotokoll** auf den Fehlertext:
   - „unauthorized“, „invalid API key“ oder Status 401/403: falscher oder
     gelöschter Schlüssel oder ein Schlüssel eines anderen Anbieters als in
     `AI_PROVIDER`.
   - „model not found“ oder 404: `AI_MODEL` gibt es bei diesem Anbieter oder
     Gateway nicht; kopiere den genauen Namen aus dessen Modellliste.
   - „insufficient credit“, „quota“ oder Status 402/429: Guthaben aufladen
     oder das Ausgabenlimit in der Konsole des Anbieters erhöhen.
4. Kommst du nicht weiter? Füge den bereinigten Fehler (ohne Schlüssel) in den
   Replit Agent ein.

---

## Bereitstellung auf Coolify

### Replit Agent diagnostiziert ohne Änderungen

1. Erstelle in deinem Coolify-Team wie in [Schritt 4](04-deploy-on-coolify.md#schnellweg-replit-agent-stellt-die-app-bereit)
   ein kurzlebiges Token nur für diese App mit **read**. Ergänze
   **read:sensitive** nur, wenn du Build-Protokolle brauchst und akzeptierst,
   dass damit auch App-Secrets sichtbar sein können. ⚠️ Prüfen: Der Quellcode
   von v4.7.13 nutzt diese Berechtigungen und blendet Build-Protokolle ohne
   Zugriff auf vertrauliche Daten aus.
2. Speichere das Token unter `COOLIFY_DIAGNOSTICS_TOKEN` in Replit **Secrets**,
   neben `COOLIFY_URL` aus Schritt 4. Im **Agent**: **„Diagnostiziere das
   letzte Coolify-Deployment dieser App mit `coolify-ready`. Ändere nichts
   und zeige keine Rohprotokolle.“**
3. Entscheide anhand der Zusammenfassung, was zu beheben ist. Fehlen die
   Protokolle, lies sie wie unten beschrieben in Coolify. Widerrufe danach
   das Diagnose-Token in Coolify und lösche es aus Replit Secrets.

### Protokolle lesen

In Coolify gibt es zwei Arten von Protokollen:

- **Deployment-Protokolle** (unter **Deployments**, neuester Eintrag):
  Was beim **Bauen** der App geschah. Prüfe sie, wenn das Deployment
  **fehlgeschlagen** ist.
- **App-Protokolle** (Tab **Logs**): Was die App **zur Laufzeit** meldet.
  Sie helfen, wenn das Deployment **erfolgreich** war, die Website aber
  nicht funktioniert.

Bei beiden steht der wichtigste Teil normalerweise **ganz unten**. Kopiere
die letzten 20–30 Zeilen ohne geheime Werte und gib sie dem Replit Agent
oder dem Admin.

### Kein Deployment-Server wird angezeigt

**⚠️ Prüfen:** Wechsle mit deinem eigenen Konto zum Coolify-Team, das dir
der Admin genannt hat. Fehlt der Server weiter, bitte den Admin, der Reihe
nach Folgendes zu prüfen:

1. **Falsches Team oder kein Server registriert:** Der Deployment-Server muss
   dem vorgesehenen Team gehören. Ein neues Team erbt `localhost` nicht.
2. **Server nicht nutzbar:** SSH-Erreichbarkeit und Validierung in Coolify prüfen.
3. **Builds only:** Ein reiner Build-Server kann die App nicht betreiben.
4. **Platzierung verweigert:** Bei einem Host nutzt der Admin `localhost`.
   Bei einem separaten Host soll der Admin deine Member-Rechte und die Regeln
   für die erste App im [Builder-Zugriff](../admin/04-builder-access.md) prüfen,
   statt allein wegen der leeren Liste mehr Rechte zu vergeben.

### Mein Repository fehlt in Coolify

**⚠️ Prüfen:** Bei einem neuen Repository klicke in der Auswahl auf **Refresh**,
falls vorhanden. Sonst lade die Seite neu und öffne den GitHub-App-Assistenten
erneut. Fehlt es weiterhin, prüfe das aktive Team und ob du seine GitHub App
auswählen kannst. Lass den Admin bei Bedarf den Zugriff der Installation prüfen.

- Wenn deine Apps in der **Organisation des Admins** liegen, prüfe, ob das
  Repository wirklich dort und nicht in deinem persönlichen Konto angelegt
  wurde. Die Repository-Adresse beginnt mit dem Organisationsnamen. Liegt
  es am falschen Ort, frage den Admin nach einer Übertragung („Transfer“).
- Wenn die Apps in **deinem persönlichen Konto** liegen, braucht die
  Coolify-GitHub-Verbindung Zugriff auf deine Repositories. Frage den Admin.
  Möglicherweise musst du in GitHub einmal unter **Settings → Applications**
  zustimmen *(Bezeichnung kann abweichen)*. Siehe [Alternativen](../alternatives.md);
  weiche nicht versehentlich auf ein persönliches Repository aus.
- Wenn nur **ausgewählte Repositories** freigegeben wurden, muss das neue
  hinzugefügt werden (auf GitHub über die Seite **Configure** der App).
  Frage bei Unsicherheit den Admin.

### Das Deployment scheitert beim Build

- Im Protokoll steht **„Dockerfile not found“** oder **„no such file“**:
  Das Build Pack passt nicht zum Repository oder die Bauanleitung wurde
  nicht gepusht. Prüfe, ob die Datei auf GitHub liegt und ob **Build Pack**
  passend auf **Dockerfile** oder **Docker Compose** steht.
- Das Protokoll meldet **fehlende Pakete** oder **„module not found“**:
  Gib dem Replit Agent den Fehlertext. Meist kann er die Bauanleitung
  korrigieren.
- Der Build endet mit **„out of memory“** oder bricht einfach ab: Der
  Server könnte zu klein sein. Sag dem Admin Bescheid.

### Das Deployment klappt, aber die Website zeigt einen Fehler

| Was du siehst | Wahrscheinliche Ursache | Was du tun kannst |
| --- | --- | --- |
| **„Bad Gateway“** oder **„502“** | Die App antwortet nicht am vorgesehenen Port oder ist beim Start abgestürzt. | Prüfe **Ports Exposes** und suche im Tab **Logs** nach einer Fehlermeldung. |
| **„No available server“** oder **„404 page not found“** (einfacher Text) | Die Webadresse ist nicht mit der App verknüpft. | Prüfe **Domains**, speichere und klicke auf **Redeploy**. |
| Der Browser meldet eine **unsichere Verbindung** | Das HTTPS-Zertifikat ist nicht bereit oder die Adresse zeigt noch nicht auf den Server. | Warte 5–10 Minuten und versuche es erneut. Wenn das Problem bleibt, bitte den Admin, den DNS-Eintrag zu prüfen. |
| **„This site can't be reached“** | Die Webadresse existiert noch nicht. | Bitte den Admin um die DNS-Einrichtung oder teste mit **Generate Domain**. |
| Die App lädt, aber **Anmeldung oder Speichern** funktioniert nicht | Eine Umgebungsvariable oder Datenbank fehlt. | Vergleiche die Coolify-Variablen mit Replits **Secrets** und frage den Admin nach der Datenbank. |

### Ich habe gepusht, aber die Live-Website ist unverändert

1. Hast du wirklich auf **Push** geklickt, statt nur einen Commit anzulegen?
   Prüfe im vereinbarten Repository auf GitHub, ob der in Coolify
   konfigurierte Branch deine aktuelle Commit-Nachricht zeigt.
2. Öffne in Coolify die App → **Deployments**. Gibt es ein neues Deployment?
   - **Nein:** Auto Deploy ist möglicherweise ausgeschaltet. Siehe
     [Schritt 4, Abschnitt 7](04-deploy-on-coolify.md#7-prüfen-ob-automatische-deployments-aktiv-sind)
     oder klicke manuell auf **Deploy** bzw. **Redeploy**.
   - **Ja, aber fehlgeschlagen:** Lies das Deployment-Protokoll (siehe oben).
   - **Ja, erfolgreich:** Lade die Website neu oder öffne sie in einem
     privaten Browserfenster.

### Ich kann mich nicht bei Coolify anmelden

**Durch Coolify-2FA ausgesperrt?** Probiere selbst einen gespeicherten
Wiederherstellungscode. Hilft das nicht, bitte den Admin, die
[Anleitung zur Kontowiederherstellung](../admin/07-reset-builder-2fa.md) zu nutzen.
Sende niemandem dein Passwort oder einen Code. Beschreibe andere Anmeldefehler
dem Admin, ohne geheime Werte weiterzugeben.

---

## Wann du den Admin fragen solltest

Bitte den Admin um Hilfe, wenn es um diese Dinge geht:

- den **Server** selbst (zu langsam, kein Speicherplatz, nicht erreichbar),
- **Webadressen** (DNS) oder **HTTPS**-Zertifikate,
- **Datenbanken** oder Datenumzüge von Replit,
- **Coolifys Zugriff auf GitHub** oder
- etwas, bei dem du unsicher bist und nichts kaputtmachen möchtest.

Dafür ist der Admin da.
