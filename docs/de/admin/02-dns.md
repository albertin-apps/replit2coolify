# 2. DNS für Apps

[English](../../admin/02-dns.md) · [Admin-Checkliste](README.md)

Jede App des Builders braucht eine Webadresse. Dafür gibt es zwei Möglichkeiten.

## Option A: Wildcard-DNS (empfohlen)

Richte es einmal ein. Danach erhält jede neue App automatisch eine Adresse unter
`apps.example.com`.

1. Lege bei deinem DNS-Anbieter einen **Wildcard-A-Eintrag** an:

   | Typ | Name | Wert |
   |---|---|---|
   | A | `*.apps` | öffentliche IPv4-Adresse deines Servers |

   (Lege bei IPv6 auch einen passenden AAAA-Eintrag an.)
2. Öffne in Coolify **Servers** → deinen Server → **General** und setze
   **Wildcard Domain** auf `https://apps.example.com`. Speichere die Einstellung.
3. Neue Anwendungen erhalten jetzt automatisch eine Domain unter `apps.example.com`.
   Setze vor dem ersten Deployment eine gut lesbare Adresse im Feld **Domains**
   der App, zum Beispiel `https://recipes.apps.example.com`.

Hinweise:

- Lass das Präfix `https://` stehen. Damit holt der Coolify-Proxy beim ersten
  Deployment ein Let's-Encrypt-Zertifikat für jede App-Domain.
- Standardmäßig stellt Coolify pro App-Domain ein eigenes Zertifikat aus, kein
  Wildcard-Zertifikat. Für eine Handvoll Apps ist das in Ordnung. Bei vielen
  Apps oder um die Limits von Let's Encrypt zu umgehen, lies die
  Coolify-Dokumentation zu Wildcard-Zertifikaten mit DNS-Challenge.
  ⚠️ Prüfe das für deine Coolify-Version.
- Stelle die voreingestellten `sslip.io`-Domains **nicht** auf `https://` um.
  Laut offizieller Dokumentation begrenzt Let's Encrypt die Anfragen für die
  gemeinsam genutzte sslip.io-Zone. Deshalb schlägt die Ausstellung fehl.
  Verwende für HTTPS deine eigene Domain.

Offizielle Dokumentation: <https://coolify.io/docs/core/networking/domains>

## Option B: ein DNS-Eintrag pro App

Falls du keine Wildcard verwenden kannst oder willst, lege vor dem Deployment
für jede App einen A-Eintrag an (`recipes.apps.example.com` → Server-IP).
Trage die vollständige Adresse `https://…` in das Feld **Domains** der App in
Coolify ein.

Nachteil: Bei jeder neuen App muss die Person mit DNS-Zugriff mithelfen. Der
Builder kann neue Apps also nicht ganz selbstständig bereitstellen.

## Eigene Domains des Builders

Hat der Builder bereits eine eigene Domain für die App (zum Beispiel aus dem
bisherigen Betrieb in Replit), richte deren A-Eintrag auf den Server und füge
die Domain dem Feld **Domains** der App in Coolify hinzu. Entferne die Domain
zuerst aus den Deployment-Einstellungen von Replit, damit nicht beide
Plattformen versuchen, sie zu beanspruchen.

Weiter: [GitHub App und Repository-Zugriff](03-github-app.md)
