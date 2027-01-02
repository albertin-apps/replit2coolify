# Schritt 4: Die App auf Coolify bereitstellen

[English](../../builder/04-deploy-on-coolify.md) · [← Zur Übersicht](README.md)

**Zeitaufwand:** etwa 15–30 Minuten pro App, einschließlich Wartezeit
beim ersten Build.
**Empfohlener Weg:** Lass den Replit Agent auf dem separaten Deployment-Host
deines Teams bereitstellen. Falls der API-Weg nicht passt, nutze die manuellen
Schritte unten.

<details>
<summary>Alternative: Der Admin legt die App auf einem Host an</summary>

Habt ihr einen Host gewählt, legt der Admin jede App auf `localhost` an.
Nenne ihm:

- den **vollständigen GitHub-Repository-Namen** (etwa
  `your-org/recipe-finder`) und den **Zielbranch**,
- **Build Pack** (Dockerfile oder Docker Compose) und **Port** aus
  [Schritt 3](03-make-app-coolify-ready.md#die-zusammenfassung-des-agents-aufbewahren),
- die **Namen** der Umgebungsvariablen. Gib geheime Werte **vertraulich**
  weiter, nicht per gewöhnlicher E-Mail oder Chat. Frage den Admin nach
  dem sicheren Übertragungsweg und
- die gewünschte **Webadresse**, wenn du schon eine im Kopf hast.

Sobald der Admin bestätigt, dass die App läuft und Auto Deploy funktioniert,
geht es mit [Schritt 5](05-updates-and-new-apps.md) weiter.

</details>

---

<details>
<summary>Was du hier tust und warum</summary>

Dein Code liegt auf GitHub. Jetzt sagst du Coolify:

1. **welches Repository** es lesen soll,
2. **wie es die App baut** (mit der Bauanleitung des Agents),
3. **an welcher Tür (Port)** die App Anfragen annimmt,
4. **welche geheimen Werte** sie braucht und
5. **welche Webadresse** Besucher verwenden sollen.

Du oder der Admin musst jede App in Coolify hinzufügen und konfigurieren.
Normalerweise legt ein Push zu GitHub keine Coolify-Ressource an. Der Admin
kann ein Repository für [GitHub-Actions-Bereitstellung](../admin/06-api-automation.md)
freischalten. Ansonsten gilt: Nach der Einrichtung
lösen Pushes auf den konfigurierten Branch automatisch Deployments aus,
wenn **Auto Deploy** aktiviert ist.

> **Zu den Schaltflächen:** Coolify wird oft aktualisiert. Die Namen
> stammen aus der Coolify-Dokumentation und dem Quellcode von v4.7.13. Suche
> nach der ähnlichsten Bezeichnung, falls sie abweichen. Coolifys eigene
> Hilfe findest du unter <https://coolify.io/docs>.

</details>

---

## Bevor du loslegst

- [ ] Die App liegt auf GitHub und ist für Coolify vorbereitet
      (Schritte 2 und 3).
- [ ] Du hast die Coolify-Adresse vom Admin, beispielsweise
      `https://coolify.example.com`, und deinen Zugang.
- [ ] Der Admin hat bestätigt, dass Server, Projekt und **Coolify GitHub
      App** bereit sind und die GitHub App das vereinbarte `owner/repo`
      in der Organisation lesen kann, der du beigetreten bist
      ([Schritt 1, Abschnitt 6](01-create-github-account.md#6-der-github-organisation-des-admins-beitreten)).
      Replits GitHub-Freigabe gibt Coolify keinen Zugriff. Für persönliche
      Repositories siehe [Alternativen](../alternatives.md).

## Schnellweg: Replit Agent stellt die App bereit

1. Prüfe, ob der Agent `Dockerfile`, `DEPLOY_NOTES.md` und `coolify.json` im
   Hauptordner vorbereitet und gepusht hat. Nutze bei Compose oder noch
   fehlender Datenbank, Volume-Einrichtung oder Datenmigration den manuellen Weg.
2. **Einmalig:** Melde dich mit deinem Coolify-Konto an und wechsle in dein
   Team. Öffne **Keys & Tokens → API Tokens → New token**. Wähle **read**,
   **write** und **deploy** nur für dieses Team, mit kurzer Laufzeit.
   Wähle nie **root**. Lass dir vom Admin bestätigen, dass die REST-API aktiv ist.
3. Hinterlege in Replit **Secrets** die HTTPS-Adresse vom Admin unter
   `COOLIFY_URL` und das Token unter `COOLIFY_API_TOKEN`. Hinterlege dort
   auch freigegebene, übertragbare App-Werte. Füge keine Werte im Agent-Chat ein.
4. Im **Agent**-Chat: **„Stelle diese App mit dem Skill `coolify-ready` auf
   Coolify bereit. Zeig mir das Ziel und frage vor jeder Änderung. Gib keine
   geheimen Werte aus.“** Bestätige Team, Repository, Branch und Domain.
   Öffne danach die App über HTTPS und prüfe ihre Hauptfunktion.

<details>
<summary>Berechtigungen, manueller Ausweichweg und Widerruf</summary>

⚠️ Prüfen: Laut Quellcode von v4.7.13 kann ein Member mit teamweitem
Write/Deploy das Token erstellen und Apps auf dem Deployment-Host des Teams
anlegen, konfigurieren und bereitstellen, sofern Ressource und GitHub App es
zulassen. Projektbezogene Tokens können keine teamweiten Ziele oder privaten
GitHub-Quellen nutzen. Erhöhe bei Zugriffsfehlern nicht deine Rolle. Der Agent
prüft `curl` und `jq` in der Replit-Shell; ihre Verfügbarkeit und der API-Weg
müssen noch praktisch getestet werden. Nutze einen freien, vom Admin
freigegebenen Hostnamen mit eingerichtetem DNS; Coolifys automatisches DNS
muss für diese Domain aus sein. Nutze bei Fehlern den manuellen Weg.
Starte diesen Weg nicht gleichzeitig mit der GitHub-Actions-Bereitstellung.

Wenn du fertig bist oder das Token offengelegt wurde: Wähle unter
**Keys & Tokens → API Tokens** beim Token **Revoke**, bestätige und lösche
danach `COOLIFY_API_TOKEN` aus Replit Secrets. Für Status und Protokolle genügt
der [Diagnoseweg ohne Änderungen](troubleshooting.md#replit-agent-diagnostiziert-ohne-änderungen).

</details>

## Manueller Ausweichweg: Das Coolify-Dashboard

> **💬 Frag deinen ChatGPT-Coach** *(optional)* nach Hilfe Bildschirm für Bildschirm:
>
> *„Ich bin bei Schritt 4 der Builder-Anleitung und stelle meine App in
> Coolify bereit. Mein Repository ist `example-org/example-app` auf dem
> Branch `main`. Laut Zusammenfassung des Agents: Build Pack: [Dockerfile oder
> Docker Compose], Port: [Zahl], Umgebungsvariablen: [nur die Namen]. Führ
> mich Bildschirm für Bildschirm durch das Hinzufügen der App.“*
>
> Der Coach kann in Coolify nicht für dich klicken. Füge niemals dein
> Coolify-Passwort oder geheime Werte ein; diese gibst du nur in Coolify ein.
> Optional: Der Cloud-Browser von ChatGPT kann diese Formulare ausfüllen,
> während du zusiehst und jede Änderung bestätigst; siehe
> [Optionale Helfer](optional-helpers.md#b-der-cloud-browser-von-chatgpt-für-coolify-formulare).

---

## 1. Bei Coolify anmelden

1. Öffne deine Coolify-Adresse (z. B. `https://coolify.example.com`).
2. Nimm die Einladung an und melde dich mit deinem eigenen Konto an. Wechsle
   zum Coolify-Team, das dir der Admin genannt hat.

**Was du siehst:** das Coolify-Dashboard. Links stehen unter anderem
**Dashboard**, **Projects** und **Servers**.

**Wenn der Browser vor einer unsicheren Verbindung warnt:** Halte an und
sage es dem Admin. Gib auf keiner Seite mit Sicherheitswarnung dein
Passwort ein.

## 2. Projekt deines Teams öffnen

Ein **Projekt** ist in Coolify ein Ordner für zusammengehörige Apps.

1. Klicke links auf **Projects**.
2. Öffne das Projekt, das der Admin eingerichtet hat, und wähle die
   vereinbarte **Umgebung**, etwa `production`.

## 3. App als neue Ressource hinzufügen

1. **⚠️ Prüfen:** Klicke im Projekt auf **+ New** oder **Add Resource**.
2. Wähle in v4.7.13 **Git Repository (with GitHub App)**.
   **⚠️ Prüfen:** In anderen Versionen kann der Eintrag **Private Repository (with GitHub App)** heißen.
   - **⚠️ Prüfen:** Wähle bei der Serverabfrage das vom Admin genannte
     Deployment-Ziel, nicht `localhost`. Fehlt es, siehe
     [Kein Deployment-Server](troubleshooting.md#kein-deployment-server-wird-angezeigt).
3. Wähle die **GitHub App** des Admins. Meist gibt es nur eine.
4. **Repository:** Wähle das Repository der App, dann **Load repository**,
   falls angezeigt (⚠️ Prüfen).
   - **Wenn ein neues Repository fehlt:** Klicke in der Auswahl auf **Refresh**,
     falls vorhanden (⚠️ Prüfen). Sonst lade die Seite neu und öffne den
     GitHub-App-Assistenten erneut. Fehlt es weiterhin, siehe
     [Fehlerbehebung](troubleshooting.md#mein-repository-fehlt-in-coolify).
5. **Branch:** der vereinbarte Branch, auf den du in Schritt 2 gepusht hast
   (meist `main`).
6. **Build Pack:** Wähle, was der Agent in `DEPLOY_NOTES.md` festgehalten hat:
   - **Dockerfile**, wenn die App eine Datei namens `Dockerfile` hat, oder
   - **Docker Compose** bei einer `docker-compose.yaml` (oder `.yml`).
7. **Port / Ports Exposes:** Wenn Coolify jetzt danach fragt, trage den Port
   aus der Zusammenfassung des Agents ein, zum Beispiel `3000`. Sonst stellst
   du ihn im nächsten Abschnitt ein.
8. Klicke auf **Continue**.

**Was du siehst:** die App-Seite **Configuration** mit Tabs oder Abschnitten
wie **General**, **Environment Variables**, **Advanced**, **Logs** und
**Deployments**.

> **TODO (Screenshot):** Coolify-Seite „New resource“ mit „Private Repository
> (with GitHub App)“.

## 4. Allgemeine Einstellungen prüfen

Unter **General** auf der Seite **Configuration**:

- **Ports Exposes:** Muss dem Port entsprechen, an dem die App lauscht
  (siehe Zusammenfassung des Agents). Bei einem falschen Port wird die App
  zwar gebaut, aber Besucher bekommen eine Fehlermeldung.
- **Domains:** Hier steht die Webadresse deiner App.
  - **Zum schnellen Test** klickst du auf **Generate Domain**. Coolify
    vergibt eine sofort nutzbare Testadresse, die etwa auf `.sslip.io`
    enden kann.
  - **Für die echte Adresse** trägst du sie mit `https://` am Anfang ein,
    zum Beispiel `https://myapp.example.com`. Der Admin muss diese Adresse
    zuerst per DNS-Eintrag auf den Server verweisen lassen. **Frage, welche
    Adressen du verwenden kannst.** Sobald das eingerichtet ist, holt
    Coolify das HTTPS-Zertifikat automatisch.
  - Bei **Docker Compose** wird die Domain pro Dienst eingestellt. Suche
    nach dem Feld **Domains** neben dem Dienst, der die Website ausliefert.
- Klicke auf **Save**.

## 5. Umgebungsvariablen (Secrets) hinzufügen

**Umgebungsvariablen** sind Einstellungen, die die App beim Start liest:
Datenbankadressen, API-Schlüssel, Passwörter. Durch Ablage hier statt im
Code bleiben Geheimnisse aus GitHub heraus. In Replit stehen sie oft unter
**Secrets**. Coolify braucht eine eigene Kopie.

1. Öffne **Environment Variables**.
2. Füge für jeden Namen aus der Liste des Agents eine Variable hinzu:
   - **Name** (auch **Key**): genau wie vorgegeben, etwa `OPENAI_API_KEY`.
     Großbuchstaben und Unterstriche sind wichtig.
   - **Value:** der geheime Wert selbst. Kopiere ihn aus Replits
     **Secrets** oder aus der ursprünglichen Quelle.
3. Klicke auf **Save** (oder **Update**).

**Tipps:**

- In **Developer view** *(Bezeichnung kann abweichen)* kannst du mehrere
  Zeilen im Format `NAME=value` auf einmal einfügen.
- Lasse Sonderoptionen wie **Build Variable** unverändert, sofern der
  Agent oder der Admin nichts anderes sagt.
- **Nutzt die App KI?** Trage die KI-Variablen aus `DEPLOY_NOTES.md` ein,
  etwa `AI_PROVIDER`, `AI_API_KEY`, `AI_MODEL` und, falls aufgeführt,
  `AI_BASE_URL`. Nimm den Schlüssel, den du für diese App angelegt hast,
  keine von Replit verwalteten Werte; siehe
  [Einen KI-Anbieter für deine App wählen](ai-providers.md). Teste die
  KI-Funktion nach dem Deployment einmal.
- **Braucht die App eine Datenbank?** Bitte den Admin, im selben Coolify-
  Projekt über **+ New** → **Database** eine hinzuzufügen. Coolify zeigt
  die Verbindungsadresse, die du zum Beispiel in `DATABASE_URL` einträgst.

## 6. App bereitstellen

1. Klicke oben rechts auf der App-Seite auf **Deploy**.
2. Coolify startet den Build. Öffne **Logs** oder den neuesten Eintrag
   unter **Deployments**, um den Fortschritt zu sehen.

**Was du siehst:** Viel technischer Text läuft über den Bildschirm. Das
ist normal, du musst nicht alles lesen. Coolify holt den Code von GitHub,
baut und startet die App und verbindet die Webadresse. Der erste Build
kann mehrere Minuten dauern.

**Wenn alles fertig ist:** Der App-Status lautet etwa **Running** (oft
grün) und das Deployment ist als **Finished** oder **Success** markiert.

3. Öffne die Webadresse der App (der Link unter **Domains**). Deine App
   sollte erscheinen.

**Wenn das Deployment fehlschlägt** (rot oder mit einem Status wie
**Failed** oder **Exited**):

1. Öffne das Deployment-Protokoll und scrolle ganz **nach unten**. Der
   eigentliche Fehler steht meistens in den letzten 20–30 Zeilen.
2. Kopiere diese Zeilen, nachdem du geheime Werte und private Angaben
   entfernt hast.
3. Füge sie beim Replit Agent mit dieser Bitte ein:
   > Meine App ließ sich auf Coolify nicht bereitstellen. Hier ist das Ende
   > des Deployment-Protokolls. Was ist schiefgelaufen und wie beheben wir es?
4. Lass es den Agent beheben. Prüfe Änderungen, Repository und Branch,
   bevor du aus Replit **pushst**. Bei aktiviertem Auto Deploy versucht
   Coolify es erneut. Sonst klicke auf **Redeploy**.

Möchtest du den Fehler zuerst erklärt bekommen? Füge dieselben bereinigten
Zeilen in deinen
[ChatGPT-Coach](README.md#dein-chatgpt-coach-optional-empfohlen) ein. Die
Änderungen am Code überlässt du dem Replit Agent.

Siehe auch [Fehlerbehebung](troubleshooting.md#bereitstellung-auf-coolify).

## 7. Prüfen, ob automatische Deployments aktiv sind

Damit Pushes auf den konfigurierten Branch die laufende App aktualisieren:

1. Öffne **Advanced** (in manchen Versionen **Advanced → Deployment**).
2. Stelle sicher, dass **Auto Deploy** eingeschaltet ist. Neuere
   Versionen zeigen eventuell „Auto deploy“ als Auswahl. Wähle dann
   **Deploy on push (webhooks)**.

Prüfe bei verbundener GitHub App, ob ein Push auf den konfigurierten
Branch unter **Deployments** auftaucht. Wenn nicht oder wenn die
Einstellung fehlt, frage den Admin.

---

## Fertig? Prüfe:

- [ ] Coolify zeigt die App als **Running** an.
- [ ] Die App öffnet sich unter ihrer Webadresse mit einem Schloss in
      der Adressleiste.
- [ ] Auto Deploy ist aktiviert.
- [ ] Die App funktioniert wie auf Replit (Anmeldung, Daten speichern usw.).

> **Besucher auf Coolify umleiten:** Wenn die App vorher über eine Replit-
> Adresse besucht wurde, behalte die Replit-Version, bis die Coolify-Version
> zuverlässig läuft. Frage den Admin dann nach der Datenübernahme und
> danach, wie die alte Adresse auf Coolify verweisen kann.

Weiter: [Schritt 5: Updates und neue Apps](05-updates-and-new-apps.md)

*Quellen: Coolify-Dokumentation (<https://coolify.io/docs>), darunter
„Automatic deployments“ und die Seite zum Docker-Compose-Build-Pack.*
