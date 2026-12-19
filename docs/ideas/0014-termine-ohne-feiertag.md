# 0014: Termin-Optionen ohne Feiertag (mit Urlaubstag)

Status: Agent Ready · Value: 7 · Stand: 2026-12-19
Quelle: Runner, 2026-12-19, bei Idee 0005
Berührt: docs/recherche/termin.md, index.html, docs/ideas/README.md
Konflikte: ADR 0007 (Sperrungen verbindlich) — gelöst: Sperr-Matrix für alle Kandidaten
Hängt ab von: Idee 0004

## Idee

- `docs/recherche/termin.md` zählt nur lange Wochenenden mit Feiertag. Im Juni, Anfang Juli und Anfang September gibt es keine.
- Sollen Wochenenden mit einem Urlaubstag (Fr oder Mo) dazukommen? Nach den Sperrzeiten (ab August, siehe
  `docs/recherche/klettergebiete.md` 5.2) wären mehr Felsen wahrscheinlich offen.
- Für Kandidat D (18.–20.9., Feiertag nur in Thüringen) braucht man aus NRW einen Urlaubstag am Montag.

Diktat 2026-12-19 (wörtlich): „Geh bitte von Fr und Mo aus. Diese Tage sind dann per Definition Workation oder Ähnliches“ → [ADR 0008](../adrs/0008-weekend-fri-to-mon-with-workation-no-inquiries.md).

## Akzeptanzkriterien

- `docs/recherche/termin.md` rechnet nach dem Modell aus ADR 0008: Jeder Kandidat geht von **Fr bis Mo**.
  Fr und Mo sind Workation an der Base, Sa und So sind volle Klettertage. Ein Feiertag am Fr oder Mo
  ist ein zusätzlicher voller Klettertag. Die bisherigen Kandidaten A–E werden auf dieses Modell umgestellt.
- Die Kandidaten umfassen **alle Wochenenden von Mai bis Oktober 2027**, kompakt in einer Tabelle:
  - Datum (Fr–Mo)
  - volle Klettertage (2 oder 3)
  - Feierabend-Klettern Fr/Mo: Sonnenuntergang aus Abschnitt 4, ab etwa 17 Uhr
  - Ferien in NRW und Thüringen
  - Zahl der Felsen, die frei, gesperrt oder unklar sind
  - Gesamteindruck
- Die **Sperr-Matrix** (Abschnitt 5) fasst die Wochenenden nach Monat oder Zeitraum zusammen, wenn die
  Sperrlage gleich ist. Sie gilt weiter verbindlich ([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)). Der Hinweis
  „Ende April 2027 nachsehen und Sperrzeiten im Kletterführer prüfen“ ist gut sichtbar.
- Die Top 3 als **[Vorschlag]** werden neu bewertet, mit mindestens einem Termin im Mai/Juni und
  einem in der 2. Jahreshälfte. Entschieden wird nichts.
- Auf der Seite (`index.html`, Abschnitt Termin-Optionen) steht das neue Modell: „Fr und Mo arbeiten
  wir von der Base aus“ o. Ä. in einem Satz. Dazu die neuen Top 3 und die verdichtete Matrix.
- Es gibt keine Anfragen an Verbände oder Behörden (ADR 0008).
- Der Selbsttest ist grün.

## Offene Fragen

–

## Umsetzung

(trägt der Runner ein)
