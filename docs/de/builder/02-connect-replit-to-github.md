# Schritt 2: Eine Replit-App mit GitHub verbinden

[English](../../builder/02-connect-replit-to-github.md) · [← Zur Übersicht](README.md)

**Zeitaufwand:** etwa 10–15 Minuten. **Häufigkeit:** einmal pro App. Danach
genügen ein paar Klicks, um Änderungen zu senden (siehe
[Schritt 5](05-updates-and-new-apps.md)).

**Bevor du Replit öffnest:** Schließe [Schritt 1](01-create-github-account.md)
ab. Halte den vereinbarten **Owner** (Organisation), den **Repository-Namen**
und den **Branch** bereit.

> **Replit-Bezeichnungen zuletzt geprüft:** 31.12.2026, anhand von
> [Replits Dokumentation zum Git pane](https://docs.replit.com/features/workspace-tools/git-interface).
> **⚠️ Prüfen:** Abfragen und Beschriftungen können abweichen.
> Sieht dein Bildschirm anders aus, schicke deinem
> [ChatGPT-Coach](README.md#dein-chatgpt-coach-optional-empfohlen) einen
> Screenshot (private Angaben verdeckt), statt zu raten.

<details>
<summary>Was du hier tust und warum</summary>

Replit und GitHub sind zwei getrennte Websites. In diesem Schritt:

1. erlaubst du Replit den Zugriff auf dein GitHub-Konto (nur beim ersten Mal),
2. erstellst oder verbindest du das vereinbarte **private Repository** in der
   GitHub-Organisation des Admins (den Ordner im Aktenschrank) und
3. **pushst** du den App-Code, das heißt, du sendest ihn von Replit dorthin.

Dafür reichen die Schaltflächen im **Git**-Bereich von Replit. **Du musst
keine Befehle** in der Shell oder Console eingeben. Wenn eine Anleitung
oder der Replit Agent `git ...`-Befehle vorschlägt, kannst du stattdessen
die Schaltflächen verwenden.

Prüfe das vorgesehene Konto und die Mitgliedschaft in der Organisation.
Kläre den genauen Owner und Branch sowie das Erstellungsrecht oder den
Schreibzugriff auf das vom Admin zugewiesene Repository. Persönliche
Repositories sind eine eigene [Alternative](../alternatives.md).

</details>

---

## Schnellweg: Replit Agent verbindet und pusht

1. Installiere den [Skill](../../../replit-skill/README.de.md). Richte `gh`
   und das kurzlebige GitHub-Token nach den
   [optionalen Helfern](optional-helpers.md#a4-ein-privates-repository-anlegen) ein.
2. Im Replit-**Agent**: **„Verbinde dieses Projekt mit `coolify-ready` mit
   `example-org/example-app` auf `main`. Lass das Repository privat und
   frage vor dem Anlegen und dem Push.“** Ersetze Repository und Branch.
3. Prüfe Repository, Branch und Commits vor der Freigabe. Sobald der Agent
   das private Repository und den letzten Commit auf GitHub bestätigt,
   [widerrufe das Token](optional-helpers.md#a5-das-token-widerrufen), wenn du es
   nicht mehr brauchst. Falls `gh`, die Freigabe oder der Zugriff nicht
   klappt, nutze den Git-Bereich unten. Mache das Repository nicht öffentlich
   und erzwinge keinen Push.

## Manueller Ausweichweg: Replits Git-Bereich

## 1. Den Git-Bereich deines Projekts öffnen

1. Öffne <https://replit.com> und melde dich an.
2. Wähle in der linken Seitenleiste **Library** und dann den Tab **Projects**.
3. Klicke auf die Karte mit dem Namen deiner App, zum Beispiel
   `recipe-finder`. Der **Project Editor** öffnet sich. Verwende genau diesen
   Projektnamen, wenn du mit dem Coach oder dem Admin sprichst.
4. Wähle im Project Editor **Tools** und dann **Git** unter **Setup**.
5. Siehst du **Initialize Git Repository**, klicke darauf. Siehst du
   stattdessen eine Liste geänderter Dateien und ein Nachrichtenfeld, ist Git
   schon eingerichtet; mach einfach weiter.

<details>
<summary>Was „Initialize Git Repository“ bedeutet</summary>

Replit beginnt damit, einen Versionsverlauf zu führen. Es wird noch nichts
gesendet. Der Replit Agent richtet das häufig automatisch ein, deshalb
fehlt die Schaltfläche manchmal.

</details>

> **TODO (Screenshot):** Replit **Tools** mit markiertem **Git** unter **Setup**.

## 2. Aus Replit bei GitHub anmelden (nur beim ersten Mal)

1. Wähle im Git-Bereich **Connect** und dann GitHub
   *(⚠️ Prüfen: Auswahl des Anbieters)*.
2. Ein GitHub-Fenster öffnet sich. Prüfe, ob dort das Konto aus Schritt 1
   angezeigt wird. Melde dich bei Bedarf an und bestätige 2FA. Wechsle das
   Konto vor der Freigabe, falls es nicht das richtige ist.
3. GitHub fragt, ob **Replit** auf dein Konto zugreifen darf. Klicke auf
   **Authorize** *(⚠️ Prüfen)*.
   - Wenn GitHub fragt, auf **welche Repositories** Replit zugreifen darf,
     bevorzuge nach Möglichkeit **Only select repositories** und füge das
     Repository jeder neuen App bei Bedarf hinzu. Wähle **All repositories**
     nur, wenn der Admin zustimmt.
   - Gewähre auch Zugriff auf die vereinbarte **Organisation**. Muss der
     Admin die Anfrage genehmigen, sag ihm Bescheid und warte.
4. Du gelangst zurück zum Git-Bereich.

**Wenn nichts passiert:** Möglicherweise blockiert dein Browser ein Pop-up.
Erlaube Pop-ups für `replit.com` (Symbol in der Adressleiste) und versuche
es erneut.

<details>
<summary>Warum diese Berechtigung wichtig ist und wie sie sich von der für Coolify unterscheidet</summary>

Ohne diese Berechtigung kann Replit keine Repositories erstellen oder Code in
deinem Namen an GitHub senden.

Diese Verbindung **Replit → GitHub** dient zum Schreiben. Der Admin richtet
eine separate **GitHub App für Coolify → GitHub** ein, damit Coolify das
Repository lesen kann und bei einem Push benachrichtigt wird. Die Freigabe
für Replit gibt Coolify keinen Zugriff und legt dort keine App an.

</details>

> **💬 Frag deinen ChatGPT-Coach** *(optional)*. Wenn der Git-Bereich oder
> die GitHub-Berechtigungsseite anders aussieht als hier, schicke einen
> Screenshot oder beschreibe sie:
>
> *„Ich bin bei Schritt 2 der Builder-Anleitung und verbinde mein
> Replit-Projekt `recipe-finder` mit GitHub. Der vereinbarte Owner ist
> `example-org`, der Branch ist `main`. Im Git-Bereich von Replit sehe ich:
> [Schaltflächen beschreiben oder Screenshot anhängen]. Was soll ich als
> Nächstes anklicken?“*
>
> Der Coach kann in Replit oder GitHub nicht für dich klicken. Füge niemals
> dein GitHub-Passwort, 2FA-Codes, Token oder den Inhalt von Dateien mit
> geheimen Werten ein.

## 3. Repository auf GitHub erstellen oder verbinden

Zeigt der Git-Bereich bereits einen Repository-Link, prüfe ihn zuerst.
Wenn du oder der Admin das vorgesehene Repository schon angelegt habt,
wähle **Connect Existing** und gib die URL an, etwa
`https://github.com/example-org/recipe-finder`. Lege kein zweites an und
pushe nicht zu einem unerwarteten Ziel.

**Empfohlen: Lege ein privates Repository für deine App an.**

1. Wähle im Git-Bereich **Create Remote**. Wähle GitHub, falls du gefragt
   wirst *(⚠️ Prüfen: Auswahl des Anbieters)*.
2. Fülle diese Felder aus:
   - **Owner:** genau die vereinbarte Organisation. Fehlt sie in der Liste,
     halte an und prüfe mit dem Admin Mitgliedschaft, Rechte und Replits
     Freigabe. Wechsle nicht zu deinem persönlichen Benutzernamen.
   - **Repository name:** kurz, kleingeschrieben, ohne Leerzeichen, etwa
     `recipe-finder`. Derselbe Name wie das Replit-Projekt hilft.
   - **Description:** optional.
   - **Sichtbarkeit:** **Wähle Private.** Kann Replit das Repository nicht
     in der vereinbarten Organisation anlegen, erstelle es mit deinem
     eigenen Konto privat auf GitHub und wähle in Replit **Connect Existing**.
3. Bestätige mit der Schaltfläche zum Anlegen.

**Was du siehst:** Der Git-Bereich zeigt einen Link zum neuen Repository,
etwa `github.com/example-org/recipe-finder`.

<details>
<summary>Braucht jede App ein eigenes Repository?</summary>

Ja. Jede App bekommt **ein Repository**, das **einmal** hier angelegt wird.
Coolify beobachtet pro App ein Repository (und einen Branch), und der
Git-Bereich von Replit verbindet ein Projekt mit einem Repository. Danach ist
jedes Update nur noch Commit und Push ([Schritt 5](05-updates-and-new-apps.md)).

Ist die Coolify GitHub App für **All repositories** in der eigenen
Organisation installiert, brauchen neue Repositorys keine separate
Coolify-Freigabe. Die App in Coolify selbst anzulegen
([Schritt 4](04-deploy-on-coolify.md)) bleibt ein eigener Schritt pro App,
den der Replit Agent über die Coolify-API für dich erledigen kann.

Andere Wege, etwa mehrere Apps in einem Repository oder vom Admin per Skript
angelegte Repositories, gibt es, sie machen es für dich aber komplizierter.
Siehe [Alternativen](../alternatives.md#ein-repository-pro-app).

Mit „Remote“ meint Git die Kopie auf GitHub. Wenn in Replit *remote* steht,
kannst du es als *GitHub* lesen.

</details>

## 4. Code zum ersten Mal pushen

„Pushen“ heißt: **eine Kopie deines neuesten Codes an GitHub senden**.

1. Prüfe unter **Review Changes** die geänderten Dateien. Markiere mit **+**
   nur die Dateien, die du senden willst. Lass Passwörter, API-Schlüssel,
   `.env`-Dateien mit Geheimnissen und private Daten weg.
2. Schreibe unter **Message** eine kurze Notiz, zum Beispiel `First version`.
3. Klicke auf **Commit N staged changes**. `N` ist die Zahl der markierten
   Dateien. Nutze **Stage and commit all changes** nur, wenn du jede
   geänderte Datei geprüft hast.
4. **Vor dem Klick auf Push** prüfst du, ob der Repository-Link das
   vereinbarte `owner/repo` nennt, das Repository **Private** ist und der
   Branch stimmt. Replit zeigt eventuell **Push branch as origin/main**
   *(⚠️ Prüfen)*; fahre nur fort, wenn `main` der vereinbarte Branch ist.
   Kannst du das Ziel nicht prüfen, frage den Admin. Klicke erst dann auf
   **Push**.
5. Wenn Replit nach **pass your GitHub credentials** fragt (zum Beispiel
   mit *„Confirm for this session“*), bestätige das. So darf Replit die
   GitHub-Anmeldung aus Abschnitt 2 verwenden.

**So prüfst du, ob es geklappt hat:** Öffne dein Repository auf GitHub (Link
im Git-Bereich). Auf dem vereinbarten Branch sollten deine Dateien zu sehen
sein und neben dem Namen **Private** stehen.

<details>
<summary>Was, wenn ein Geheimnis schon committet wurde?</summary>

Halte an und frage vor dem Push um Hilfe. Das Abwählen einer Datei entfernt
sie nicht aus dem Verlauf, der gesendet würde. Der Admin kann beim
Aufräumen helfen, und der geheime Wert sollte beim ausstellenden Dienst
ersetzt werden.

Ein *Commit* ist ein gespeicherter Stand deines Codes mit deiner Notiz.

</details>

> **TODO (Screenshot):** Replit-Git-Bereich nach einem erfolgreichen Push, mit
> sichtbarem Repository-Link.

---

## Wenn es anders aussieht

| Was du siehst | Was es bedeutet | Was du tun kannst |
| --- | --- | --- |
| „Repository already exists“ | Der Name existiert schon beim gewählten Owner. | Kläre mit dem Admin, ob du das Repository verbinden oder einen anderen Namen wählen sollst. |
| „Permission denied“ / „Authentication failed“ | Replits Berechtigung fehlt oder ist abgelaufen, oder dir fehlt Schreibzugriff. | Wiederhole Abschnitt 2 und bestätige den Schreibzugriff mit dem Admin. |
| Push wird abgelehnt: Das Remote „contains work you do not have“ | Jemand oder etwas hat den Code direkt auf GitHub geändert. | Prüfe Repository und Branch, klicke auf **Pull** und prüfe das Ergebnis vor dem nächsten Push. Bei Unsicherheit hilft der Admin. |
| Kein **Git** unter **Tools** → **Setup** | Replit hat es verschoben oder umbenannt. | Klicke auf **+** in der Tab-Leiste des Editors, öffne **Tools & files** und suche nach `Git`. Oder schicke dem Coach einen Screenshot. |
| Der Agent bietet an, Befehle einzugeben | Er möchte in der Shell helfen. | Bitte ihn, den Git-Bereich zu verwenden, und prüfe das Ziel vor dem Push selbst. |

Weitere Hilfe: [Fehlerbehebung](troubleshooting.md#github-und-replit).

---

## Fertig? Prüfe:

- [ ] Die Dateien der App sind auf GitHub sichtbar.
- [ ] Das Repository ist als **Private** gekennzeichnet.
- [ ] Du kennst den vollständigen Namen `owner/repo` und den Zielbranch;
      beides brauchst du in Schritt 4.

Weiter: [Schritt 3: Die App für Coolify vorbereiten](03-make-app-coolify-ready.md)

*Quellen: Replit-Dokumentation, „Using the Git pane“
(<https://docs.replit.com/features/workspace-tools/git-interface>) und
„Projects“ (<https://docs.replit.com/home/projects>).*
