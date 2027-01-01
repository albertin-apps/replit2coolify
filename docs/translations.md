# Maintaining the English and German guides

[Deutsch](#übersetzungspflege)

English is authoritative. **Every pull request that revises an English guide must
update the corresponding German page in the same PR.** Add, move, or remove
both versions together.

| English | German |
|---|---|
| [`README.md`](../README.md) | [`README.de.md`](../README.de.md) |
| [`docs/builder/`](builder/README.md) (all pages) | [`docs/de/builder/`](de/builder/README.md) (same filenames) |
| [`docs/admin/`](admin/README.md) (all pages) | [`docs/de/admin/`](de/admin/README.md) (same filenames) |
| [`docs/alternatives.md`](alternatives.md) | [`docs/de/alternatives.md`](de/alternatives.md) |
| [`chatgpt/README.md`](../chatgpt/README.md) | [`chatgpt/README.de.md`](../chatgpt/README.de.md) |
| [`chatgpt/INSTRUCTIONS.md`](../chatgpt/INSTRUCTIONS.md) | [`chatgpt/INSTRUCTIONS.de.md`](../chatgpt/INSTRUCTIONS.de.md) |
| [`chatgpt/REFERENCE.md`](../chatgpt/REFERENCE.md) | [`chatgpt/REFERENCE.de.md`](../chatgpt/REFERENCE.de.md) |
| [`replit-skill/README.md`](../replit-skill/README.md) | [`replit-skill/README.de.md`](../replit-skill/README.de.md) |

Review both versions together: check step order, permissions, warnings, example
values, language links, and local links including heading anchors. Keep commands,
paths and service UI labels aligned. Both languages use the same
[Replit skill](../replit-skill/coolify-ready/SKILL.md). When it changes, check both
setup pages in the same PR. Keep both coach instruction files under 5,000 characters
(count with `wc -m`), because they must fit ChatGPT's project **Instructions** field.
When the coach instructions or reference change, update the **Kit version** date at
the top of both reference files, so builders can tell whether their uploaded copy is
current.

## Übersetzungspflege

Die englische Fassung ist maßgeblich. **Wer eine englische Anleitung ändert,
aktualisiert die entsprechende deutsche Seite im selben Pull Request.** Lege
Seiten in beiden Sprachen an, verschiebe oder entferne sie gemeinsam.
Die Zuordnung steht in der Tabelle oben.

Prüfe beide Fassungen gemeinsam: Reihenfolge, Berechtigungen, Warnhinweise,
Beispielwerte, Sprachwechsel und interne Links samt Sprungmarken. Befehle, Pfade
und Menübezeichnungen müssen übereinstimmen. Beide Fassungen verwenden denselben
[Replit-Skill](../replit-skill/coolify-ready/SKILL.md). Wenn er sich ändert, prüfe
beide Einrichtungsseiten im selben PR. Beide Coach-Anweisungen bleiben unter 5.000
Zeichen (mit `wc -m` zählen), damit sie in das Feld **Instructions** des
ChatGPT-Projekts passen.
Ändern sich die Coach-Anweisungen oder die Referenz, aktualisiere das Datum
**Kit-Stand** oben in beiden Referenzdateien, damit Builder erkennen, ob ihre
hochgeladene Kopie aktuell ist.
