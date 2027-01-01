# Einen KI-Anbieter für deine App wählen

[English](../../builder/ai-providers.md) · [← Zurück zur Übersicht](README.md)

**Lies diese Seite, wenn deine App KI-Funktionen hat**, etwa ein Chatfenster,
Zusammenfassungen, Bilderzeugung oder Transkription. **Wann:** während
[Schritt 3](03-make-app-coolify-ready.md), bevor du in
[Schritt 4](04-deploy-on-coolify.md) bereitstellst. Apps ohne KI-Funktionen
können diese Seite überspringen.

> **Mit offizieller Dokumentation abgeglichen:** 2027-01-01. Anbieter ändern
> ihre Konsolen oft, und die Menübezeichnungen hier wurden nicht am Bildschirm
> geprüft. Mit **⚠️ Prüfen** markierte Bezeichnungen können abweichen; nimm
> die nächstliegende oder folge der unten verlinkten Anleitung des Anbieters.

---

## Warum Replits eingebaute KI nicht mitkommt

Wenn du den Replit Agent in einem bezahlten Replit-Tarif um KI-Funktionen
bittest, richtet er sie meist mit **Replit AI Integrations** ein. In der
Antwort des Agents stand dann **„OpenAI (Replit managed)“**, **„Anthropic
(Replit managed)“** oder Ähnliches. Replit verwaltet dabei den Schlüssel des
Anbieters für dich und rechnet die Nutzung über deine Replit-Credits ab
([Replit AI Integrations](https://docs.replit.com/features/integrations/replit-ai-integrations)).

Dieser Zugang gehört Replit, nicht deiner App. Sobald deine App auf Coolify
läuft, braucht sie **einen eigenen API-Schlüssel** eines KI-Anbieters, der in
Coolifys Umgebungsvariablen steht. Replits Dokumentation unterstützt diesen
„eigenen Schlüssel“ auch über Replit **Secrets**, sodass derselbe Schlüssel die
App auch auf Replit am Laufen hält.

<details>
<summary>Wie Replit die App verbindet und warum das auf Coolify nicht funktioniert</summary>

Laut Replits Dokumentation verwaltet Replit die Zugangsdaten und rechnet über
dein Replit-Konto ab. Wie die App sie erhält, ist dort nicht beschrieben. Bei
so gebauten Apps wurden Variablen wie `AI_INTEGRATIONS_OPENAI_API_KEY` und
`AI_INTEGRATIONS_OPENAI_BASE_URL` beobachtet (ähnliche Namen für Anthropic und
andere), wobei die Basisadresse auf einen Replit-Endpunkt statt auf die
Adresse des Anbieters zeigt **⚠️ Prüfen** in deinem Projekt.

Replit sagt nicht, dass diese Werte außerhalb von Replit funktionieren. Geh
davon aus, dass sie es nicht tun: Es sind Replits Zugangsdaten, gebunden an
dein Replit-Konto und dessen Abrechnung. **Kopiere sie nicht nach Coolify.**
Ersetze sie wie unten beschrieben durch deinen eigenen Schlüssel.

</details>

---

## Kurzanleitung

1. **Prüfe, ob deine App Replits KI nutzt.** Frag im Agent-Chat des Projekts:

   > Nutzt diese App Replit AI Integrations oder von Replit verwaltete
   > KI-Zugangsdaten? Nenne die KI-Anbieter, Modelle und die **Namen** der
   > Umgebungsvariablen. Zeige keine Werte.

2. **Wähle einen Anbieter** mit der [Tabelle unten](#anbieter-wählen). Im
   Zweifel nimm das Unternehmen, dessen KI du schon kennst, und behalte das
   Modell, das die App heute nutzt.
3. **Lege einen API-Schlüssel** für diese App in der Konsole des Anbieters an,
   lade Guthaben auf und setze ein Ausgabenlimit ([so geht's](#api-schlüssel-anlegen)).
4. **Speichere den Schlüssel in Replit Secrets**, niemals im Chat oder im
   Code. Nimm den Namen aus dem nächsten Schritt, meist `AI_API_KEY`.
5. **Bitte den Agent umzustellen** (er nutzt den
   [Skill coolify-ready](../../../replit-skill/coolify-ready/SKILL.md)):

   > Diese App wird auf Coolify laufen. Ersetze Replit AI Integrations durch
   > meinen eigenen API-Schlüssel von [OpenAI / Anthropic / xAI / OpenRouter /
   > Vercel AI Gateway]. Lies `AI_PROVIDER`, `AI_API_KEY`, `AI_MODEL` und bei
   > Bedarf `AI_BASE_URL` aus Umgebungsvariablen. Mein Schlüssel liegt schon
   > in Replit Secrets als `AI_API_KEY`. Trage die Namen in `.env.example` und
   > `DEPLOY_NOTES.md` ein.

6. **Klicke in Replit auf Run** und probiere die KI-Funktion einmal aus. Sie
   nutzt jetzt deinen eigenen Schlüssel; die Nutzung erscheint daher beim
   Anbieter, nicht auf Replits Nutzungsseite.
7. **In Schritt 4** trägst du dieselben Variablennamen in Coolifys
   [Umgebungsvariablen](04-deploy-on-coolify.md#5-umgebungsvariablen-secrets-hinzufügen)
   ein und [testest nach dem Deployment](#nach-dem-deployment-testen).

> **💬 Frag deinen ChatGPT-Coach** *(optional)*:
>
> *„Meine App nutzt KI. Der Agent sagte, sie nutzt [Anbieter] (Replit
> managed). Ich habe ein Abo für [ChatGPT / Claude / Grok], oder: Ich habe
> schon ein API-Konto bei [Anbieter]. Hilf mir, einen Anbieter zu wählen, und
> führe mich durch das Anlegen eines Schlüssels. Den Schlüssel gebe ich
> selbst ein.“*
>
> Füge niemals einen API-Schlüssel in ChatGPT oder einen anderen Chat ein.

---

## Anbieter wählen

| Du bist … | Nimm | Gut zu wissen |
|---|---|---|
| **Neu bei APIs, mit einem Abo für ChatGPT, Claude oder Grok** | Die **API** desselben Unternehmens: [OpenAI API platform](https://platform.openai.com), [Claude Console](https://platform.claude.com), [xAI Console](https://console.x.ai) | Dein Chat-Abo **bezahlt nicht die API-Nutzung deiner App**. Die API hat ein eigenes Konto, eine eigene Abrechnung und Preise nach Verbrauch ([OpenAI](https://help.openai.com/en/articles/9039756-managing-billing-for-chatgpt-and-the-api-platform), [Anthropic](https://support.claude.com/en/articles/9876003-why-is-claude-api-usage-billed-separately-from-my-paid-claude-plan)). Auch xAIs Schnellstart verlangt Guthaben im Console-Konto ([xAI](https://docs.grok.com/developers/quickstart)). Lege dort einen API-Schlüssel an und lade Guthaben auf. |
| **Schon mit einem API-Konto** bei OpenAI, Anthropic oder xAI | Dein bestehendes Konto | Lege **einen Schlüssel pro App** an, am besten in einem eigenen Projekt oder Workspace, und setze ein Ausgabenlimit. Halte die Schlüssel anderer Apps getrennt. |
| **Willst Modelle leicht ausprobieren oder wechseln oder mehrere Anbieter nutzen** | [OpenRouter](https://openrouter.ai/docs/quickstart) oder [Vercel AI Gateway](https://vercel.com/docs/ai-gateway) | Ein Schlüssel erreicht viele Modelle verschiedener Unternehmen; ein Modellwechsel ist meist nur eine Änderung an `AI_MODEL`. Nachteile: Ein weiteres Unternehmen steht zwischen App und Modell, mit eigenem Konto, Gebühren und Datenregeln (siehe unten). |
| **Unsicher** | Das Unternehmen, dessen KI die App heute nutzt | Dann ändert der Agent am wenigsten Code. Frag den Admin, wenn jemand anderes zahlt. |

<details>
<summary>Mehr zu den flexiblen Optionen: OpenRouter und Vercel AI Gateway</summary>

Beide sind **Gateways**: Deine App schickt Anfragen an sie, und sie leiten sie
an den Anbieter des Modells weiter.

- **OpenRouter** arbeitet mit vorausbezahltem Guthaben. Laut OpenRouter werden
  die Preise der Anbieter ohne Aufschlag auf die Nutzung weitergegeben, beim
  Kauf von Guthaben fällt aber eine Gebühr an
  ([OpenRouter-FAQ](https://openrouter.ai/docs/faq)). Prompts und Antworten
  werden standardmäßig nicht protokolliert, die angebundenen Anbieter haben
  aber eigene Datenregeln
  ([Logging](https://openrouter.ai/docs/guides/privacy/logging),
  [Anbieter-Logging](https://openrouter.ai/docs/guides/privacy/provider-logging)).
  Schlüssel können Ausgabenlimits haben
  ([Limits](https://openrouter.ai/docs/api_reference/limits)).
- **Vercel AI Gateway** braucht ein Vercel-Konto für Schlüssel und
  Abrechnung, deine App muss aber nicht auf Vercel laufen. Laut Vercel gibt es
  keinen Aufschlag auf die Tokenpreise der Anbieter
  ([AI Gateway](https://vercel.com/docs/ai-gateway),
  [Preise](https://vercel.com/docs/ai-gateway/pricing)). Schlüssel können
  Budgets haben ([Budgets](https://vercel.com/docs/ai-gateway/observability-and-spend/budgets)).

Prüfe aktuelle Preise und Datenbedingungen, bevor du echte Nutzerdaten
sendest. Verarbeitet deine App sensible Daten, stimme die Wahl mit dem Admin ab.

</details>

---

## Die Einstellungen deiner App

Der Skill coolify-ready bittet den Agent, diese **Umgebungsvariablen** zu
lesen. Der Agent kann stattdessen anbieterspezifische Namen wie
`OPENAI_API_KEY` verwenden; die genauen Namen stehen in `DEPLOY_NOTES.md`.

| Name | Was hineinkommt | Geheim? |
|---|---|---|
| `AI_PROVIDER` | `openai`, `anthropic`, `xai`, `openrouter` oder `vercel` | Nein |
| `AI_API_KEY` | Der Schlüssel, den du für diese App angelegt hast | **Ja** |
| `AI_MODEL` | Der Modellname aus der Modellliste des Anbieters | Nein |
| `AI_BASE_URL` | Nur wenn die Notizen des Agents ihn verlangen (siehe unten) | Nein |

<details>
<summary>Basisadressen für OpenAI-kompatible Dienste</summary>

OpenAI, xAI, OpenRouter und Vercel AI Gateway verstehen Anfragen im
OpenAI-Format. Ein Client in der App erreicht also jeden davon, wenn man die
Basisadresse ändert. Anthropic nutzt ein eigenes SDK oder ein Gateway.

| Anbieter | `AI_BASE_URL` |
|---|---|
| OpenAI | Leer lassen (Standard des SDK) |
| Anthropic | Leer lassen, wenn Anthropics SDK genutzt wird |
| xAI | `https://api.grok.com/v1` laut [xAIs Schnellstart](https://docs.grok.com/developers/quickstart) **⚠️ Prüfen**: ältere Anleitungen nutzen `https://api.x.ai/v1` |
| OpenRouter | `https://openrouter.ai/api/v1` ([Schnellstart](https://openrouter.ai/docs/quickstart)) |
| Vercel AI Gateway | `https://ai-gateway.vercel.sh/v1` ([OpenAI-kompatible API](https://vercel.com/docs/ai-gateway/sdks-and-apis/openai-chat-completions)) |

Modellnamen unterscheiden sich je Dienst; Gateways setzen zum Beispiel meist
das Unternehmen davor, wie bei `openai/…`. Kopiere den genauen Namen aus der
Modellliste des Dienstes.

</details>

---

## API-Schlüssel anlegen

Die Schritte ähneln sich überall. Die Bezeichnungen unterscheiden sich je
Anbieter und ändern sich oft (**⚠️ Prüfen** am Bildschirm).

1. Melde dich in der **Entwicklerkonsole** des Anbieters an (nicht in der
   Chat-App), mit aktivierter 2FA.
2. Hinterlege im Bereich **Billing** eine Zahlungsmethode oder Guthaben.
3. Lege, wenn angeboten, ein **Projekt** oder einen **Workspace** mit dem
   Namen der App an, zum Beispiel `recipe-finder`.
4. Setze ein **Ausgabenlimit** oder Budget (siehe Tabelle).
5. Lege einen **API-Schlüssel** mit dem Namen der App an. Kopiere ihn sofort;
   die meisten Konsolen zeigen ihn nur beim Anlegen.
6. Füge ihn direkt in Replit **Secrets** als `AI_API_KEY` ein. In Schritt 4
   fügst du ihn in Coolifys **Environment Variables** ein. Sonst nirgends.

| Anbieter | Schlüssel anlegen | Ausgabenlimits |
|---|---|---|
| OpenAI | [API keys](https://platform.openai.com/api-keys), [Schnellstart](https://developers.openai.com/api/docs/quickstart) | Monatliche Limits pro Organisation, Projekt oder Schlüssel ([Spend limits](https://developers.openai.com/api/docs/guides/spend-limits)) |
| Anthropic | [Claude Console](https://platform.claude.com), [Einstieg](https://platform.claude.com/docs/en/get-started) | **Spend limits** in der Console, auch pro Workspace ([Rate limits](https://platform.claude.com/docs/en/api/rate-limits)) |
| xAI | [xAI Console](https://console.x.ai), [Schnellstart](https://docs.grok.com/developers/quickstart) | Vorausbezahltes Guthaben; weitere Limits in der Console **⚠️ Prüfen** |
| OpenRouter | [Schnellstart](https://openrouter.ai/docs/quickstart) | Vorausbezahltes Guthaben und Limits pro Schlüssel ([Limits](https://openrouter.ai/docs/api_reference/limits)) |
| Vercel AI Gateway | [Einstieg](https://vercel.com/docs/ai-gateway/getting-started) | Budgets pro Schlüssel ([Budgets](https://vercel.com/docs/ai-gateway/observability-and-spend/budgets)) |

---

## Schlüssel schützen und Kosten begrenzen

- **Nur zwei Orte:** Replit **Secrets** und Coolify **Environment
  Variables**. Ein Schlüssel gehört nie in Code, `.env.example`, einen Commit,
  einen Screenshot, eine E-Mail oder einen Chat, auch nicht in deinen
  ChatGPT-Coach.
- **Ein Schlüssel pro App**, damit du die Kosten jeder App siehst und eine
  abschalten kannst, ohne die anderen zu stören.
- **Setze ein Ausgabenlimit**, bevor die App live geht, und prüfe die
  Nutzung in der Konsole des Anbieters nach den ersten Tagen.
- **Tausche den Schlüssel** im Zweifel aus: neuen anlegen, in Replit Secrets
  und in Coolify ersetzen, neu bereitstellen, testen, dann den alten löschen.
- **Widerrufe sofort** einen Schlüssel, der offengelegt wurde (in einen Chat
  kopiert, auf GitHub gepusht, in einem Screenshot zu sehen), und lege einen
  neuen an.

<details>
<summary>Warum das wichtig ist</summary>

Wer deinen Schlüssel hat, kann den KI-Dienst auf deine Kosten nutzen, bis du
ihn löschst. Ausgabenlimits begrenzen den Schaden. Mitarbeitende an einem
Replit-Projekt können geheime Werte sehen; lade nur Menschen ein, denen du
vertraust. OpenAIs
[Leitfaden zur Schlüsselsicherheit](https://help.openai.com/en/articles/5112595-best-practices-for-api-key-safety)
beschreibt dieselben Regeln.

</details>

---

## Nach dem Deployment testen

1. Wenn das Coolify-Deployment fertig ist, öffne die App und nutze die
   KI-Funktion einmal.
2. Prüfe, ob die Anfrage auf der Nutzungsseite des Anbieters erscheint (das
   kann ein paar Minuten dauern).
3. Schlägt es fehl, öffne in Coolify die **Logs**, such den Fehler nahe dem
   Ende und lies unter
   [Fehlerbehebung](troubleshooting.md#ki-funktionen-gehen-nach-dem-umzug-nicht-mehr) nach.

---

## Fertig? Prüfe:

- [ ] Die App nutzt keine von Replit verwalteten KI-Zugangsdaten mehr.
- [ ] Dein eigener Schlüssel steht in Replit Secrets, und die KI-Funktion
      klappt mit **Run**.
- [ ] Der Schlüssel hat ein Ausgabenlimit und wird nur von dieser App genutzt.
- [ ] `DEPLOY_NOTES.md` nennt die KI-Variablennamen für Coolify.

Zurück zu [Schritt 3](03-make-app-coolify-ready.md) oder weiter zu
[Schritt 4](04-deploy-on-coolify.md).

*Quellen: Replit,
„[Replit AI Integrations](https://docs.replit.com/features/integrations/replit-ai-integrations)“
und „[Secrets](https://docs.replit.com/core-concepts/project-editor/app-setup/secrets)“;
die oben verlinkten Seiten der Anbieter.*
