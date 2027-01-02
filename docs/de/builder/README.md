# Builder-Leitfaden: Replit-Apps auf dem eigenen Coolify-Server betreiben

[English](../../builder/README.md) · [Projektstartseite](../../../README.de.md)

Dieser Leitfaden richtet sich an dich, wenn du **Apps auf Replit baust**. Wir
nennen dich **Builder**. Du musst nicht programmieren können. Jeder Schritt
erklärt dir:

- **was** du anklickst,
- **warum** das wichtig ist und
- **was du tun kannst, wenn dein Bildschirm anders aussieht**.

**Erst die Kurzfassung.** Jeder Schritt zeigt die nötigen Handgriffe.
Hintergründe und Erklärungen zum „Warum“ sind in Abschnitten wie dem folgenden
eingeklappt. Klicke auf den Pfeil ▶, wenn du mehr wissen willst.

<details>
<summary>Wenn eine Schaltfläche bei dir anders aussieht</summary>

Websites benennen Schaltflächen um und verschieben Menüs. Wenn eine
Schaltfläche bei dir etwas anders heißt, suche nach der ähnlichsten
Bezeichnung. Wo die genaue Aufschrift unklar ist, steht *(Bezeichnung kann
abweichen)* oder **⚠️ Prüfen**. Die Replit-Schritte nennen, wann ihre
Bezeichnungen zuletzt geprüft wurden. Im Zweifel schicke deinem ChatGPT-Coach
einen Screenshot (private Angaben verdeckt), statt zu raten.

</details>

---

## Das Prinzip

Deine Apps liegen heute auf **Replit**. Dort *baust* du sie. Replit kann sie
auch *hosten*, also im Internet erreichbar halten.

Du **baust weiterhin wie gewohnt auf Replit**, aber deine Apps werden **auf
einem privaten Server gehostet**, der mit **Coolify** verwaltet wird. Die
Person, die wir **Admin** nennen, richtet den Server für dich ein, nachdem
sie die gemeinsame GitHub-Organisation eingerichtet hat.

**GitHub** gibt den Code von Replit an den Server weiter:

```mermaid
flowchart LR
    A[Du baust auf Replit] -->|Push| B[GitHub speichert den Code]
    B -->|Nach der Einrichtung von Coolify| C[Coolify baut und startet die App]
    C --> D[Besucher öffnen deine App]
```

1. **Replit** ist deine Werkstatt. Du und der Replit Agent erstellt dort die App.
2. **GitHub** ist ein privater Aktenschrank für deinen App-Code. Replit
   sendet eine Kopie des Codes dorthin (ein „Push“).
3. **Coolify** ist die Serversoftware. Sie holt den Code von GitHub, baut
   daraus eine lauffähige App und stellt sie unter einer Webadresse bereit.

<details>
<summary>Warum nicht direkt auf Replit hosten?</summary>

Auf einem Host unter eurer Kontrolle lassen sich die Hosting-Kosten besser
planen. Deine Apps sind nicht an eine einzelne Plattform gebunden. Replit
bleibt deine Werkstatt.

</details>

---

## Wer macht was?

| Aufgabe | Wer | Wie oft |
| --- | --- | --- |
| GitHub-Organisation einrichten und verwalten, dich als Mitglied einladen und Repository-Zugriff bestätigen | **Admin** | Vor der Einrichtung von Coolify |
| GitHub-Konto verifizieren, der Organisation beitreten und Zugriff prüfen | **Du** | Bevor du Replit öffnest |
| ChatGPT-Coach einrichten (optional, empfohlen) | **Du** | Einmalig, parallel zu Schritt 1 |
| Coolify, separaten Deployment-Host, dein Team, Domains, HTTPS und GitHub App einrichten | **Admin** | Einmalig, nach der GitHub-Einrichtung |
| Privates Repository anlegen und die Replit-App damit verbinden | **Du** | Einmal pro App |
| App mit dem Replit Agent für Coolify vorbereiten | **Du** | Einmal pro App |
| App in Coolify hinzufügen | **Du** beim empfohlenen Weg | Einmal pro App |
| Änderungen vornehmen und an GitHub senden | **Du** | Wann immer du möchtest |
| App nach Änderungen erneut bereitstellen | **Automatisch** | Sobald die App hinzugefügt und Auto Deploy aktiviert ist |

**Empfohlen: Apps selbst anlegen.** Nach der einmaligen Einrichtung legst du
private Repositorys und Apps in deinem Coolify-Team auf dem separaten
Deployment-Host an. Der Replit Agent kann beides mit deiner Freigabe erledigen.
Ein Push allein legt keine App an, außer der Admin hat den optionalen
Actions-Workflow aktiviert.

**Alternative mit einem Host:** Der Admin legt jede App an. Nenne ihm
Repository (`owner/repo`) und Branch.

---

## Die Schritte

Beim ersten Mal gehst du in dieser Reihenfolge vor. Jeder Schritt dauert
ungefähr 10 bis 30 Minuten.

1. [GitHub-Konto verifizieren und der Organisation des Admins beitreten](01-create-github-account.md).
   Das ist Voraussetzung für die empfohlene Automatisierung. Der Admin
   beginnt mit der [GitHub-Organisation](../admin/00-github-organization.md),
   noch vor der Einrichtung von Coolify.

   **Parallel zu diesem Schritt (optional, empfohlen):**
   [Richte deinen ChatGPT-Coach ein](#dein-chatgpt-coach-optional-empfohlen).
   Richte ihn zuerst ein, wenn du Hilfe beim Anlegen deines GitHub-Kontos
   möchtest. Sonst richte ihn direkt nach diesem Schritt ein, bevor du Replit
   öffnest.
2. [Eine Replit-App mit GitHub verbinden](02-connect-replit-to-github.md).
   Einmal pro App.
3. [Die App für Coolify vorbereiten](03-make-app-coolify-ready.md).
   Einmal pro App, mit der Anleitungsdatei aus diesem Projekt.
4. [Die App auf Coolify bereitstellen](04-deploy-on-coolify.md). Einmal pro App.
5. [Updates und neue Apps](05-updates-and-new-apps.md). Deine Routine für
   den Alltag.

Hilfeseiten:

- [Fehlerbehebung](troubleshooting.md): Was tun, wenn etwas schiefläuft?
- [Glossar](glossary.md): Technische Begriffe einfach erklärt.
- [Einen KI-Anbieter für deine App wählen](ai-providers.md): für Apps mit
  KI-Funktionen, weil Replits eingebaute KI auf Coolify nicht funktioniert.
- [ChatGPT-Coach](../../../chatgpt/README.de.md): Optional, parallel zu
  Schritt 1 einrichten und dann in der ganzen Anleitung nutzen.
- [Optionale Helfer](optional-helpers.md): Repositorys mit `gh` in Replit
  prüfen und Coolify-Formulare unter Aufsicht mit dem Cloud-Browser von
  ChatGPT ausfüllen.
- [Alternativen](../alternatives.md): Persönliche Repositories und andere
  Abläufe sind vom empfohlenen Organisations-Setup getrennt.

---

## Dein ChatGPT-Coach (optional, empfohlen)

Ein **ChatGPT-Coach** ist ein privates ChatGPT-Projekt mit den Anweisungen aus
diesem Kit. Er folgt diesen Schritten in derselben Reihenfolge und hilft, wenn
ein Bildschirm anders aussieht, ein Begriff unklar ist oder etwas nicht
klappt. Du brauchst ihn nicht unbedingt, aber er hilft, wenn GitHub neu für
dich ist.

- **Wann:** parallel zu [Schritt 1](01-create-github-account.md). Danach
  steht er bereit, wenn du Replit verbindest, die App vorbereitest, sie in
  Coolify bereitstellst und Fehler behebst.
- **Wie:** Das dauert etwa fünf Minuten und erfordert ein ChatGPT-Konto. Folge
  der Anleitung [ChatGPT-Coach einrichten](../../../chatgpt/README.de.md):
  privates Projekt anlegen, die kurzen Coach-Anweisungen einfügen, die
  Coach-Referenz als Datei hochladen und für jede App einen neuen Chat starten.
- **Macht dort weiter, wo du warst:** Zu Beginn jedes Chats fragt der Coach,
  welche Schritte du schon erledigt hast, und überspringt sie.
- **Nach einer Pause zurück?** Hast du den Coach schon früher eingerichtet,
  [aktualisiere ihn](../../../chatgpt/README.de.md#coach-schon-eingerichtet-so-aktualisierst-du-ihn)
  zuerst: Ersetze Anweisungen und Dateien durch die aktuellen und starte einen
  neuen Chat. Die Einrichtung hat sich geändert, prüfe daher auch deine
  Mitgliedschaft in der Organisation, das Anlegen privater Repositorys und den
  Login in dein Coolify-Team.
- **Wo er hilft:** Achte auf die Kästen **💬 Frag deinen ChatGPT-Coach** in
  den einzelnen Schritten. Jeder enthält eine Beispielnachricht zum Kopieren
  und Anpassen.
- **Was er nicht kann:** Er kann in GitHub oder Coolify weder klicken noch
  sich anmelden oder Einstellungen ändern. Klicken musst du selbst. Die
  Replit-Verbindung von ChatGPT arbeitet nur mit Apps, die in diesem
  ChatGPT-Chat erstellt wurden. Ändere deine App daher mit dem Replit Agent in
  deinem Projekt. Zwei optionale Helfer, `gh` in Replit und den
  beaufsichtigten Cloud-Browser von ChatGPT, erklärt
  [Optionale Helfer](optional-helpers.md). Weitere Extras und ihre Risiken
  stehen unter
  [Alternativen](../alternatives.md#7-optionale-hilfswerkzeuge-vorher-entscheiden).
- **Füge niemals** Passwörter, 2FA- oder Wiederherstellungscodes,
  API-Schlüssel, Token oder andere geheime Werte in ChatGPT ein. Teile nur die
  *Namen* von Variablen und Fehlermeldungen ohne geheime Werte.

---

## Bevor du loslegst

- [ ] Du kannst dein **E-Mail-Postfach** öffnen. GitHub schickt dir einen Code.
- [ ] Du hast ein **Smartphone** für eine Sicherheits-App (siehe Schritt 1).
- [ ] *(Optional, empfohlen)* Du kannst dich bei **ChatGPT** anmelden, damit
      du den [Coach](#dein-chatgpt-coach-optional-empfohlen) parallel zu
      Schritt 1 einrichten kannst.
- [ ] Bevor du Replit öffnest, bestätigst du das GitHub-Konto und die
      Organisationsmitgliedschaft. Kläre den genauen Owner und wer das
      Repository anlegt ([Schritt 1](01-create-github-account.md)).
- [ ] Für Schritt 2 kannst du dich bei **Replit** anmelden.
- [ ] Vor Schritt 4 prüfst du, dass die einmalige Einrichtung steht. Der Admin nennt dir:
  - die **Coolify-Adresse**, beispielsweise `https://coolify.example.com`
    (deine Adresse ist eine andere),
  - die **Coolify-Einladung**, dein Team, Projekt, Umgebung und Deployment-Host und
  - die Bestätigung, dass Coolifys GitHub App **All repositories** der Organisation abdeckt.

> **Halte Adressen und Passwörter privat.** Hier stehen erfundene Beispiele wie
> `coolify.example.com` und `myapp.example.com`. Veröffentliche deine echte
> Serveradresse, Passwörter oder geheime Schlüssel nicht in Foren,
> öffentlichen GitHub-Repositories oder geteilten Screenshots.

---

## Woher dieser Ablauf kommt

Der Ablauf Replit → GitHub → Coolify orientiert sich an einer öffentlich
zugänglichen Anleitung in der Dokumentation eines Hosting-Anbieters. Der
Artikel diente nur als Referenz für die Schritte. Das Projekt **steht in
keiner Verbindung zu einem Hosting-Anbieter**. Du brauchst keinen bestimmten
Anbieter; der Coolify-Server kann überall laufen.
