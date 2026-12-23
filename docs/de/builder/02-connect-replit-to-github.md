# Schritt 2: Eine Replit-App mit GitHub verbinden

[English](../../builder/02-connect-replit-to-github.md) · [← Zur Übersicht](README.md)

**Zeitaufwand:** etwa 10–15 Minuten. **Häufigkeit:** einmal pro App. Danach
genügen ein paar Klicks, um Änderungen zu senden (siehe
[Schritt 5](05-updates-and-new-apps.md)).

---

## Was du hier tust und warum

Replit und GitHub sind zwei getrennte Websites. In diesem Schritt:

1. erlaubst du Replit den Zugriff auf dein GitHub-Konto (nur beim ersten Mal),
2. erstellst oder verbindest du das vereinbarte **private Repository** in der
   GitHub-Organisation des Admins (den Ordner im Aktenschrank) und
3. **pushst** du den App-Code, das heißt, du sendest ihn von Replit dorthin.

Dafür reichen die Schaltflächen im **Git**-Werkzeug von Replit. **Du musst
keine Befehle** in der Shell oder Console eingeben. Wenn eine Anleitung
oder der Replit Agent `git ...`-Befehle vorschlägt, kannst du stattdessen
die Schaltflächen verwenden.

**Bevor du Replit öffnest:** Schließe [Schritt 1](01-create-github-account.md)
ab. Prüfe das vorgesehene Konto und die Mitgliedschaft in der Organisation.
Kläre den genauen Owner und Branch sowie das Erstellungsrecht oder den
Schreibzugriff auf das vom Admin zugewiesene Repository. Persönliche
Repositories sind eine eigene [Alternative](../alternatives.md).

> **Zu den Schaltflächen:** Replit ändert seine Oberfläche regelmäßig. Die
> Bezeichnungen stammen aus der Replit-Dokumentation und neueren Anleitungen,
> können aber leicht abweichen. Suche nach der ähnlichsten Bezeichnung. Wenn
> du nicht weiterkommst, frage den Replit Agent: *„Wo ist das Git-Werkzeug,
> und wie verbinde ich dieses Projekt mit GitHub?“*

---

## 1. Git-Werkzeug öffnen

1. Öffne deine App (dein **Repl**) in Replit.
2. Suche den Bereich **Tools**. Er ist meist links oder über eine
   **+**-Schaltfläche erreichbar, die einen neuen Tab öffnet *(Position kann
   abweichen)*.
3. Wähle **Git**. Du kannst im Suchfeld unter **Tools** auch „Git“ eingeben.

**Was du siehst:**

- Falls die App noch kein Git verwendet, erscheint möglicherweise
  **Initialize Repository** *(Bezeichnung kann abweichen)*. Klicke darauf:
  Replit beginnt, einen Versionsverlauf zu führen. Es wird noch nichts gesendet.
- Wenn es schon einen Verlauf gibt (der Replit Agent richtet ihn häufig
  automatisch ein), siehst du eine Dateiliste und ein Nachrichtenfeld. In
  dem Fall kannst du einfach weitermachen.

> **TODO (Screenshot):** Replit-Liste „Tools“ mit markiertem „Git“.

## 2. Aus Replit bei GitHub anmelden (nur beim ersten Mal)

1. Klicke im Git-Werkzeug auf **Connect to GitHub** oder **Sign in with GitHub**
   *(Bezeichnung kann abweichen)*.
2. Ein GitHub-Fenster öffnet sich. Prüfe, ob dort das Konto aus Schritt 1
   angezeigt wird. Melde dich bei Bedarf an und bestätige 2FA. Wechsle das
   Konto vor der Freigabe, falls es nicht das richtige ist.
3. GitHub fragt, ob **Replit** auf dein Konto zugreifen darf. Klicke auf
   **Authorize** *(Bezeichnung kann abweichen)*.
   - Wenn GitHub fragt, auf **welche Repositories** Replit zugreifen darf,
     bevorzuge nach Möglichkeit **Only select repositories**. Füge das
     Repository jeder neuen App bei Bedarf hinzu. Wähle **All repositories**
     nur, wenn der Admin dem breiteren Zugriff zustimmt.
   - Gewähre auch Zugriff auf die vereinbarte **Organisation**. Falls
     der Admin die Anfrage genehmigen muss, sag ihm Bescheid und warte
     auf die Freigabe.
4. Du gelangst zurück zu Replit.

**Warum das wichtig ist:** Ohne diese Berechtigung kann Replit keine
Repositories erstellen oder Code in deinem Namen an GitHub senden.

Diese Verbindung **Replit → GitHub** dient zum Schreiben. Der Admin richtet
eine separate **GitHub App für Coolify → GitHub** ein, damit Coolify das
Repository lesen kann und bei einem Push benachrichtigt wird. Die Freigabe
für Replit gibt Coolify keinen Zugriff und legt dort keine App an.

**Wenn nichts passiert:** Möglicherweise blockiert dein Browser Pop-ups.
Suche das Symbol für blockierte Pop-ups in der Adressleiste, erlaube
Pop-ups für `replit.com` und versuche es erneut.

> **💬 Frag deinen ChatGPT-Coach** *(optional)*. Wenn das Git-Werkzeug oder
> die GitHub-Berechtigungsseite anders aussieht als hier, beschreibe, was du
> siehst:
>
> *„Ich bin bei Schritt 2 der Builder-Anleitung und verbinde meine Replit-App
> mit GitHub. Der vereinbarte Owner ist `example-org`, der Branch ist `main`.
> Im Git-Werkzeug von Replit sehe ich: [Schaltflächen beschreiben]. Was soll
> ich als Nächstes anklicken?“*
>
> Der Coach kann in Replit oder GitHub nicht für dich klicken. Füge niemals
> dein GitHub-Passwort, 2FA-Codes, Token oder den Inhalt von Dateien mit
> geheimen Werten ein.

## 3. Repository auf GitHub erstellen oder verbinden

Wenn der Admin ein vorhandenes Repository zugewiesen hat, benutze im
Git-Werkzeug die Option für ein vorhandenes Remote *(Bezeichnung kann
abweichen)* und gib die vereinbarte GitHub-URL an. Lege kein zweites
Repository an. Falls Replit bereits ein Remote anzeigt, prüfe es zuerst.
Frage den Admin, wenn das Remote woandershin zeigt oder du vorhandene
Änderungen nicht sicher übernehmen kannst.

Wenn du das Repository anlegst:

1. Suche nach **Create Remote**, **Create repository on GitHub** oder
   **Connect to GitHub** *(Bezeichnung kann abweichen)*.
2. Fülle diese Felder aus:
   - **Owner:** genau die vereinbarte Organisation. Fehlt sie in der
     Liste, halte an und prüfe mit dem Admin die Mitgliedschaft, Rechte und
     Replit-Freigabe. Wechsle nicht zu deinem persönlichen Benutzernamen.
   - **Repository name:** ein kurzer Name ohne Leerzeichen wie
     `recipe-finder`. Verwende Kleinbuchstaben, Zahlen und Bindestriche.
   - **Description:** optional.
   - **Private:** **aktiviere bzw. wähle Private**. So sieht die
     Öffentlichkeit den Code nicht. Coolify erhält über die separate
     Berechtigung des Admins Zugriff.
3. Klicke auf **Create Repository on GitHub** *(Bezeichnung kann abweichen)*.

**Was du siehst:** Das Git-Werkzeug zeigt einen Link zum neuen Repository
(etwa `github.com/your-org/recipe-finder`).

> **Hinweis:** Mit „Remote“ meint Git die Kopie auf GitHub. Wenn in Replit
> *remote* steht, kannst du es als *GitHub* lesen.

## 4. Code zum ersten Mal pushen

„Pushen“ heißt: **eine Kopie deines neuesten Codes an GitHub senden**.

1. Prüfe im Git-Werkzeug die Liste deiner **Änderungen** und wähle nur die
   Dateien, die du senden willst. Schließe Passwörter, API-Schlüssel,
   `.env`-Dateien mit Geheimnissen und private Daten aus. Steht ein Geheimnis
   bereits in einem Commit, frage vor dem Push um Hilfe. Das Abwählen einer
   Datei entfernt sie nicht aus dem Verlauf.
2. Schreibe ins **Nachrichtenfeld** eine kurze Beschreibung der Version,
   zum Beispiel `First version`.
3. Klicke auf **Commit** *(Bezeichnung kann abweichen)*. Verwende
   **Stage and commit all changes** nur, wenn du alle Änderungen geprüft
   hast und senden willst. Ein *Commit* ist ein gespeicherter Stand mit
   deiner Nachricht.
4. **Vor dem Klick auf Push** prüfst du, ob die Remote-URL dem vereinbarten
   `owner/repo` entspricht, das Repository **Private** ist und der
   Zielbranch mit dem Admin vereinbart ist. Replit zeigt beispielsweise
   **Push branch as origin/main**. Fahre nur fort, wenn `origin` genau
   dieses Repository und `main` der vereinbarte Branch ist. Wenn du das Ziel
   nicht prüfen kannst, frage den Admin. Klicke erst dann auf **Push**
   *(Bezeichnung kann abweichen)*.
5. Wenn Replit nach **pass your GitHub credentials** fragt (zum Beispiel
   mit **Confirm for this session**), bestätige das. So darf Replit die
   GitHub-Anmeldung aus Abschnitt 2 verwenden.

**So prüfst du, ob es geklappt hat:** Öffne dein Repository auf GitHub
über den Link im Git-Werkzeug oder die vereinbarte URL auf
<https://github.com>. Auf dem vereinbarten Branch sollten deine Dateien
zu sehen sein. Neben dem Repository-Namen steht **Private** oder ein
kleines Schloss.

> **TODO (Screenshot):** Replit-Git-Werkzeug nach einem erfolgreichen
> Push, mit sichtbarem Repository-Link.

---

## Wenn es anders aussieht

| Was du siehst | Was es bedeutet | Was du tun kannst |
| --- | --- | --- |
| „Repository already exists“ | Der Name existiert schon beim gewählten Owner. | Kläre mit dem Admin, ob du das Repository verbinden oder einen anderen Namen wählen sollst. |
| „Permission denied“ / „Authentication failed“ | Replits Berechtigung fehlt oder ist abgelaufen, oder dir fehlt Schreibzugriff. | Wiederhole Abschnitt 2 und bestätige den Schreibzugriff mit dem Admin. |
| Push wird abgelehnt: Das Remote „contains work you do not have“ | Jemand oder etwas hat den Code direkt auf GitHub geändert. | Prüfe Remote und Branch, klicke auf **Pull** und prüfe das Ergebnis vor dem nächsten Push. Bei Unsicherheit hilft der Admin. |
| Kein Git-Werkzeug unter **Tools** | Replit hat es verschoben oder umbenannt. | Suche nach „Git“ oder „Version control“ oder frage den Replit Agent. |
| Der Agent bietet an, Befehle einzugeben | Er möchte in der Shell helfen. | Bitte ihn, das Git-Werkzeug zu verwenden, und prüfe das Ziel vor dem Push selbst. |

Weitere Hilfe: [Fehlerbehebung](troubleshooting.md#github-und-replit).

---

## Fertig? Prüfe:

- [ ] Die Dateien der App sind auf GitHub sichtbar.
- [ ] Das Repository ist als **Private** gekennzeichnet.
- [ ] Du kennst den vollständigen Namen `owner/repo` und den Zielbranch;
      beides brauchst du in Schritt 4.

Weiter: [Schritt 3: Die App für Coolify vorbereiten](03-make-app-coolify-ready.md)

*Quelle: Replit-Dokumentation, „Using the Git pane“
(<https://docs.replit.com/features/workspace-tools/git-interface>).*
