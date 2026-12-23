# Builder-Leitfaden: Replit-Apps auf dem eigenen Coolify-Server betreiben

[English](../../builder/README.md) · [Projektstartseite](../../../README.de.md)

Dieser Leitfaden richtet sich an dich, wenn du **Apps auf Replit baust**. Wir
nennen dich **Builder**. Du musst nicht programmieren können. Jeder Schritt
erklärt dir:

- **was** du anklickst,
- **warum** das wichtig ist und
- **was du tun kannst, wenn dein Bildschirm anders aussieht**.

> Websites benennen Schaltflächen um und verschieben Menüs. Wenn eine
> Schaltfläche bei dir etwas anders heißt, suche nach der ähnlichsten
> Bezeichnung. Wo die genaue Aufschrift unklar ist, steht *(Bezeichnung
> kann abweichen)*.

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

**Warum nicht direkt auf Replit hosten?** Bei einem gemeinsamen Server musst
du dich nur um einen Ort kümmern. Die Kosten sind planbar, und deine Apps
sind nicht an eine einzelne Plattform gebunden. Replit bleibt deine Werkstatt.

---

## Wer macht was?

| Aufgabe | Wer | Wie oft |
| --- | --- | --- |
| GitHub-Organisation einrichten und verwalten, dich als Mitglied einladen und Repository-Zugriff bestätigen | **Admin** | Vor der Einrichtung von Coolify |
| GitHub-Konto verifizieren, der Organisation beitreten und Zugriff prüfen | **Du** | Bevor du Replit öffnest |
| Coolify-Server, Webadresse, HTTPS und GitHub-Verbindung einrichten | **Admin** | Einmalig, nach der GitHub-Einrichtung |
| Replit-App mit GitHub verbinden | **Du** | Einmal pro App |
| App mit dem Replit Agent für Coolify vorbereiten | **Du** | Einmal pro App |
| App in Coolify hinzufügen | **Du** *oder* der **Admin** | Einmal pro App |
| Änderungen vornehmen und an GitHub senden | **Du** | Wann immer du möchtest |
| App nach Änderungen erneut bereitstellen | **Automatisch** | Sobald die App hinzugefügt und Auto Deploy aktiviert ist |

Der Admin kann jede App für dich in Coolify hinzufügen. Nenne ihm dazu den
vollständigen Repository-Namen (`owner/repo`) und den Branch. Ein Push zu
GitHub legt keine Coolify-Ressource an.

---

## Die Schritte

Beim ersten Mal gehst du in dieser Reihenfolge vor. Jeder Schritt dauert
ungefähr 10 bis 30 Minuten.

1. [GitHub-Konto verifizieren und der Organisation des Admins beitreten](01-create-github-account.md).
   Das ist Voraussetzung für die empfohlene Automatisierung. Der Admin
   beginnt mit der [GitHub-Organisation](../admin/00-github-organization.md),
   noch vor der Einrichtung von Coolify.
   **Vor Schritt 2 (optional, als Begleitung empfohlen):**
   [Richte ein privates ChatGPT-Projekt für deinen Coach ein](../../../chatgpt/README.de.md).
   Der Coach kann den aktuellen Schritt erklären, dir beim Prüfen helfen und
   Fragen für den Admin vorschlagen. Die Änderungen nimmst du oder der Admin vor.
2. [Eine Replit-App mit GitHub verbinden](02-connect-replit-to-github.md).
   Einmal pro App.
3. [Die App für Coolify vorbereiten](03-make-app-coolify-ready.md).
   Einmal pro App, mit der Anleitungsdatei aus diesem Projekt.
4. [Die App auf Coolify bereitstellen](04-deploy-on-coolify.md). Einmal pro
   App, durch dich oder den Admin.
5. [Updates und neue Apps](05-updates-and-new-apps.md). Deine Routine für
   den Alltag.

Hilfeseiten:

- [Fehlerbehebung](troubleshooting.md): Was tun, wenn etwas schiefläuft?
- [Glossar](glossary.md): Technische Begriffe einfach erklärt.
- [Alternativen](../alternatives.md): Persönliche Repositories und andere
  Abläufe sind vom empfohlenen Organisations-Setup getrennt.

---

## Bevor du loslegst

- [ ] Du kannst dein **E-Mail-Postfach** öffnen. GitHub schickt dir einen Code.
- [ ] Du hast ein **Smartphone** für eine Sicherheits-App (siehe Schritt 1).
- [ ] Bevor du Replit öffnest, bestätigst du das GitHub-Konto und die
      Organisationsmitgliedschaft. Kläre den genauen Owner und wer das
      Repository anlegt ([Schritt 1](01-create-github-account.md)).
- [ ] Für Schritt 2 kannst du dich bei **Replit** anmelden.
- [ ] Vor Schritt 4 bestätigt der Admin, dass Coolify bereit ist. Er gibt dir:
  - die **Coolify-Adresse**, beispielsweise `https://coolify.example.com`
    (deine Adresse ist eine andere),
  - einen **Coolify-Zugang**, falls du selbst Apps hinzufügst, und
  - die Bestätigung, dass Coolifys GitHub App dein Repository lesen kann.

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
