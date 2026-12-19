# 0005: Recherche — Termin-Optionen 2027 (Mai/Juni oder 2. Jahreshälfte)

Status: Agent Ready · Value: 8 · Stand: 2026-12-19
Quelle: Diktat 2026-12-19, [ADR 0005](../adrs/0005-group-of-four-sport-climbing-date-open.md)
Berührt: docs/recherche/termin.md (neu), docs/ideas/README.md
Konflikte: ADR 0007 (Sperrungen verbindlich) — gelöst: Sperrung pro Fels und Termin ausweisen
Hängt ab von: –

## Idee

Diktat (wörtlich): „Ich denke an Mai/Juni oder 2. jahrehälfte - ist alles noch etwas offen.“

Welche langen Wochenenden 2027 passen? Es zählen Feiertage, Wetter, Sperrzeiten wegen Brutzeiten
und der Andrang am Fels. Entschieden wird später in der Gruppe.

## Akzeptanzkriterien

- `docs/recherche/termin.md` listet alle langen Wochenenden (mindestens 3 Tage) im Mai, im Juni und
  von Juli bis Dezember 2027. Grundlage sind die Feiertage in **NRW** (Start) und **Thüringen** (Ziel),
  jeweils mit Quelle. Brückentage sind als solche markiert, ebenso Feiertage, die nur in einem der
  beiden Länder gelten.
- Ein Abschnitt zum Klima im Thüringer Wald bzw. in Eisenach je Monat von Mai bis Oktober:
  Temperatur, Regentage, Sonnenstunden. Quelle ist der DWD oder eine ähnliche, die Normalperiode ist genannt.
  November und Dezember stehen nur kurz drin, mit einer Einschätzung, ob man dann noch draußen klettern kann.
- **Sperrungen sind verbindlich** ([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)): eine Matrix mit den Felsen aus Idee 0002 als Zeilen und den
  Kandidaten-Wochenenden als Spalten. Jede Zelle ist `frei`, `gesperrt` (mit Grund, z. B. Wanderfalke) oder
  `unklar, vorher prüfen`. Felsen, die ganzjährig gesperrt sind, stehen in einer eigenen Liste.
  Jede Sperrung hat eine Quelle und das Jahr, auf das sie sich bezieht. Brutsperren werden jedes Jahr
  neu festgelegt, deshalb gibt es einen Hinweis, wo man kurz vor der Fahrt nachsieht.
  Ist 0002 noch nicht fertig, wird eigens recherchiert und auf 0002 verwiesen.
- Pro Kandidat steht dabei, wie viele **gebohrte Routen im Bereich UIAA 5–6 und 7–8** an den freien
  Felsen übrig bleiben, so weit bekannt.
- Schulferien in NRW und Thüringen 2027, mit Quelle, als Hinweis auf vollen Fels und Stau.
- Sonnenuntergang (Eisenach) je Monat, also wie viel Tageslicht zum Klettern bleibt.
- Eine Tabelle der Kandidaten mit Datum, Tagen, Feiertag, Klima, Sperrungen, Ferien und
  Zahl der freien Felsen und Gesamteindruck. Ein Wochenende, an dem die wichtigen Felsen gesperrt sind, fällt nach hinten. Am Ende steht eine Top 3 als **[Vorschlag]**, eine davon im Mai/Juni und eine in
  der 2. Jahreshälfte. Entschieden wird nichts.
- Jede Angabe hat eine Quelle, Unsicheres ist markiert.

## Offene Fragen

–

## Umsetzung

(trägt der Runner ein)
