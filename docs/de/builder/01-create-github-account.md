# Schritt 1: GitHub-Konto verifizieren und der Organisation des Admins beitreten

[English](../../builder/01-create-github-account.md) · [← Zur Übersicht](README.md)

**Zeitaufwand:** etwa 15–20 Minuten. **Häufigkeit:** einmalig.

---

## Was GitHub ist und wofür du es brauchst

GitHub bewahrt den Code deiner App zwischen Replit und Coolify auf. Du
brauchst ein kostenloses Konto mit 2FA und die Mitgliedschaft in der
Organisation des Admins.

<details>
<summary>Mehr über GitHub und diesen Ablauf</summary>

GitHub ist eine Website, die den Code von Softwareprojekten speichert. Stell
es dir als **Aktenschrank mit Gedächtnis** vor: GitHub behält die Versionen,
die du dort speicherst.

GitHub **vermittelt** in diesem Ablauf zwischen Replit und Coolify:

- Replit **sendet** den Code deiner App an GitHub.
- Coolify **holt** den Code von GitHub und führt ihn aus.

Coolify kann nicht direkt auf Replit zugreifen. Du meldest dich mit **deinem
eigenen Konto** an, aber im empfohlenen Ablauf gehören die Repositories der
**Organisation des Admins**. Ein verifiziertes Konto und die Mitgliedschaft
sind Voraussetzung. Der Admin beginnt mit der [GitHub-Organisation](../admin/00-github-organization.md),
noch vor Coolify. Ein persönliches Repository ist ein eigener Weg; siehe
[Alternativen](../alternatives.md).

Der GitHub-Tarif **Free** reicht aus. Er enthält unbegrenzt viele **private**
Repositories. Ein Repository ist der Ordner einer App im Aktenschrank.

</details>

> **💬 Frag deinen ChatGPT-Coach** *(optional)*. Wenn du den
> [Coach vorher einrichtest](../../../chatgpt/README.de.md), begleitet er dich
> bei der Registrierung und der Zwei-Faktor-Authentifizierung (2FA), zum Beispiel:
>
> *„Ich bin bei Schritt 1 der Builder-Anleitung. Hilf mir, mein GitHub-Konto
> anzulegen und die Zwei-Faktor-Authentifizierung einzuschalten. Sag mir
> immer nur einen Klick und warte auf mich.“*
>
> Füge niemals dein Passwort, per E-Mail gesendete oder 6-stellige Codes, den
> QR-Code oder Einrichtungsschlüssel oder deine Wiederherstellungscodes in den
> Chat ein.

---

## 1. Konto erstellen (falls du noch keins hast)

Wenn du bereits das GitHub-Konto hast, das du mit Replit verwenden möchtest,
melde dich dort an und gehe zu Abschnitt 2.

1. Öffne <https://github.com/signup> im Browser.
2. Gib eine **E-Mail-Adresse** ein, deren Postfach du regelmäßig prüfst.
   GitHub schickt wichtige Sicherheitsmeldungen dorthin.
3. Wähle ein langes, **einzigartiges Passwort**, das du sonst nirgends
   verwendest. Ein Passwortmanager kann es erstellen und speichern.
4. Wähle einen **Benutzernamen**. Er wird Teil deiner GitHub-Adressen, etwa
   `github.com/your-username`. Wähle etwas Einfaches und Seriöses; den
   Namen später zu ändern ist umständlich.
5. Beantworte die Frage zu den **E-Mail-Einstellungen** nach Wunsch.
6. Löse das **Rätsel**, mit dem GitHub prüft, dass du ein Mensch bist.
7. Klicke auf **Create account** *(Bezeichnung kann abweichen)*.

> **Mit Google oder Apple registrieren:** Das geht ebenfalls. Eine separate
> E-Mail-Adresse und ein Passwort machen die Anmeldung bei GitHub meist
> einfacher, wenn eine andere Website wie Replit dich darum bittet.

**Was du als Nächstes siehst:** Eine Seite fragt nach einem Code, den GitHub
dir per E-Mail geschickt hat.

## 2. E-Mail-Adresse des GitHub-Kontos verifizieren

Du hast schon ein Konto? Öffne über dein Profilbild **Settings → Emails**.
Ist deine Adresse bereits bestätigt, geh zu Abschnitt 4. Falls nicht, starte
dort die Bestätigung und prüfe dein Postfach.

1. Suche in deinem Postfach nach der Nachricht von GitHub.
2. Übertrage den Code auf die GitHub-Seite oder klicke den Link in der
   Nachricht an, falls es einen gibt.

**Warum das wichtig ist:** Erst nach der Bestätigung kannst du Repositories
erstellen oder andere Dienste verbinden.

**Wenn die Nachricht fehlt:** Warte ein paar Minuten, prüfe den Spamordner
und suche auf der GitHub-Seite nach **Resend**.

## 3. Fragebogen überspringen (optional)

GitHub kann nach der geplanten Nutzung fragen oder einen kostenpflichtigen
Tarif vorschlagen. Du kannst antworten oder die Fragen überspringen. **Wähle
den Tarif Free**, wenn du gefragt wirst. Kostenpflichtige Funktionen brauchst
du nicht.

---

## 4. Zwei-Faktor-Authentifizierung (2FA) aktivieren

<details>
<summary>Was 2FA bedeutet und warum GitHub es verlangt</summary>

**Was 2FA bedeutet.** Bei der Anmeldung brauchst du **zwei Dinge**: dein Passwort **und** etwas,
das nur du hast, meistens dein Telefon. Das Passwort allein reicht dann
nicht, um sich anzumelden.

**Warum das hier wichtig ist.** GitHub verlangt 2FA von Personen, die Code veröffentlichen. Das gilt auch
für deinen App-Code. GitHub zeigt dir unter Umständen einen Hinweis mit
einer Frist für die Aktivierung. Richte 2FA lieber gleich in Ruhe ein.

</details>

### Empfehlung: Authenticator-App verwenden

Eine **Authenticator-App** zeigt alle 30 Sekunden einen neuen sechsstelligen
Code. Kostenlose Möglichkeiten sind Google Authenticator, Microsoft
Authenticator oder die entsprechende Funktion deines Passwortmanagers.

1. Installiere eine Authenticator-App auf deinem Telefon.
2. Klicke auf GitHub oben rechts auf dein **Profilbild** → **Settings**.
3. Klicke links auf **Password and authentication**.
4. Klicke unter **Two-factor authentication** auf **Enable two-factor
   authentication**.
5. GitHub zeigt einen **QR-Code** (einen quadratischen Strichcode). Öffne
   die Authenticator-App, wähle **add account** oder **+** und richte die
   Kamera darauf.
6. Gib den sechsstelligen GitHub-Code aus der App auf GitHub unter
   **Verify the code from the app** ein.
7. GitHub zeigt deine **Wiederherstellungscodes**. **Das ist wichtig:**
   - Klicke auf **Download** oder kopiere die Codes. Bewahre sie sicher
     auf, etwa im Passwortmanager oder ausgedruckt in einer Schublade.
   - Die Codes sind Ersatzschlüssel, falls du dein Telefon verlierst und
     dich nicht mehr wie gewohnt anmelden kannst.
8. Bestätige, dass du die Codes gespeichert hast, und schließe die
   Einrichtung ab.

**Wenn du den QR-Code nicht scannen kannst:** Folge dem Link **setup key**
unter dem Code. Gib den angezeigten Textcode in deiner Authenticator-App ein.

### Optional: Passkey hinzufügen

Mit einem **Passkey** meldest du dich per Fingerabdruck, Gesichtserkennung
oder Geräte-PIN an, ohne einen Code einzutippen. Sobald du eine
Authenticator-App oder SMS eingerichtet hast, kannst du einen Passkey
hinzufügen:

1. Öffne **Settings** → **Password and authentication**.
2. Klicke unter **Passkeys** auf **Add a passkey** und folge den Hinweisen auf
   deinem Gerät.

Das ist optional. Die Authenticator-App genügt.

> **TODO (Screenshot):** GitHub-Seite „Password and authentication“ mit der
> Schaltfläche „Enable two-factor authentication“.

---

## 5. Empfohlene Einstellungen

- **Repositories privat halten.** Wenn Replit im nächsten Schritt ein
  Repository anlegt, wähle **Private**. Nur Personen und Integrationen
  mit entsprechender Berechtigung sehen den Code. Die *Website* der App
  kann trotzdem öffentlich sein. Passwörter und Schlüssel gehören nicht
  ins Repository.
- **Profilbild und Namen hinzufügen** (optional). So erkennt der Admin
  dich bei Einladungen leichter.

---

## 6. Der GitHub-Organisation des Admins beitreten

Eine **GitHub-Organisation** ist ein gemeinsamer Arbeitsbereich, ähnlich
einem geteilten Ordner. Der Admin ist Owner der Organisation und lädt dich
als **Mitglied** ein, nicht als Owner. Später gibt er der GitHub App von
Coolify Zugriff auf die gewünschten Repositories. Dein Beitritt allein
gibt Coolify keinen Zugriff.

1. Prüfe, ob du auf GitHub mit dem vorgesehenen Konto angemeldet bist.
   Nenne dem Admin genau diesen Benutzernamen.
2. Suche die E-Mail von GitHub mit einem Betreff wie
   *„… invited you to join …“*. Manchmal erscheint auch oben auf GitHub
   ein Hinweis.
3. Klicke auf **View invitation** (oder **Join**) und dann auf **Join**, um
   der Organisation beizutreten *(Bezeichnungen können abweichen)*.
4. Öffne über dein Profilbild den Punkt **Your organizations** und prüfe,
   ob genau die erwartete Organisation in diesem Konto angezeigt wird.

**Wenn keine Einladung ankommt:** Bitte den Admin um eine Einladung für
das vorgesehene Konto. Weiche nicht versehentlich auf ein persönliches
Repository aus.

**Wenn die Einladung abgelaufen ist:** Bitte den Admin um eine neue.

---

## 7. Vor dem Öffnen von Replit prüfen, ob alles bereit ist

Vereinbare mit dem Admin den genauen GitHub-**Owner** (den Namen der
Organisation), den Repository-Namen und den Zielbranch. Klärt, wer das
private Repository anlegt: Der Admin bestätigt entweder, dass du ein
Repository in der Organisation anlegen darfst, oder er legt es an bzw.
weist es dir zu und gibt dir **Schreibzugriff**. Falls dir ein Repository
zugewiesen wurde, öffne dessen GitHub-Seite und prüfe den Zugriff mit dem
vorgesehenen Konto. Das ist nur eine Vorabprüfung: Du brauchst weder Replit
zu öffnen noch ein Test-Repository anzulegen oder etwas zu pushen.

## Fertig? Prüfe:

- [ ] Du kannst dich mit dem vorgesehenen Konto bei <https://github.com>
      anmelden und die E-Mail-Adresse ist verifiziert.
- [ ] 2FA ist aktiviert und du kannst deine Authenticator-App oder deinen
      Passkey verwenden.
- [ ] Die Wiederherstellungscodes sind sicher aufbewahrt.
- [ ] Du hast die Einladung angenommen und siehst die erwartete Organisation
      unter deinem Profilbild → **Your organizations**.
- [ ] Owner, Repository-Name, Branch und die Zuständigkeit für das Anlegen
      sind vereinbart. Der Admin hat das Erstellungsrecht oder den
      Schreibzugriff bestätigt.

Noch kein Coach? Jetzt ist ein guter Zeitpunkt, deinen
[ChatGPT-Coach einzurichten](README.md#dein-chatgpt-coach-optional-empfohlen)
(optional), bevor du Replit öffnest.

Weiter: [Schritt 2: Eine Replit-App mit GitHub verbinden](02-connect-replit-to-github.md)
