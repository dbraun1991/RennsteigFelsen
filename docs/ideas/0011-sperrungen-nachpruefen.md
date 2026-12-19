# 0011: Sperrungen und Niveau in der Gebiets-Recherche nachziehen

Status: Agent Ready · Value: 9 · Stand: 2026-12-19
Quelle: Diktat 2026-12-19 (wörtlich): „Bitte bei den recherchen beachten, dass manche felsen nicht beklettert werden dürfen (brutzeiten). Kletterniveau ist auch wie bei gesäuse.“
Berührt: docs/recherche/klettergebiete.md, docs/ideas/README.md
Konflikte: ADR 0007 (Sperrungen verbindlich, Niveau 5–6/7–8) — gelöst: wird hier eingearbeitet
Hängt ab von: Idee 0002

## Idee

Die Vorgabe kam, als Idee 0002 schon in Arbeit war. Darum prüft und ergänzt diese Idee
`docs/recherche/klettergebiete.md` danach, so dass sie [ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md) erfüllt.

## Akzeptanzkriterien

- Die Vergleichstabelle hat eine Spalte **„Sperrung“**. Jeder Fels bzw. Sektor bekommt genau einen Wert:
  - `frei`
  - `ganzjährig gesperrt`
  - `gesperrt von–bis (Grund)`, z. B. Brutzeit Wanderfalke oder Uhu
  - `unklar, vorher prüfen`

  Ohne Quelle gibt es nie `frei`. Jede Sperrung nennt ihre Quelle und das Jahr, auf das die Quelle sich bezieht.
- Ein eigener Abschnitt **„Nicht bekletterbar“** listet:
  - die ganzjährig gesperrten Felsen
  - die Felsen, an denen Klettern ganz verboten ist (z. B. Naturschutzgebiet, Kernzone)

  Es gibt einen Hinweis, ob der Kletterführer solche Felsen trotzdem beschreibt. Seiten sind als Verweis erlaubt, Inhalte werden nicht übernommen.
- Ein Abschnitt **„Vor der Fahrt prüfen“** nennt die Stellen mit Link, wo aktuelle Brutsperren stehen,
  etwa beim AKN Thüringen, bei der DAV-Felsinfo, bei der Naturschutzbehörde oder an Schildern vor Ort.
  Dazu der Zeitpunkt, ab dem die Sperren für 2027 voraussichtlich bekannt sind.
- Die Empfehlung aus 0002 ist auf **UIAA 5–6, an starken Tagen 7–8** ausgerichtet (wie Ges-use) und
  empfiehlt keinen Fels für einen Zeitraum, in dem er gesperrt ist.
- Die bisherigen Inhalte aus 0002 bleiben erhalten. Nur nötige Umbauten sind erlaubt.
- Jede Angabe hat eine Quelle, Unsicheres ist markiert.

## Offene Fragen

–

## Umsetzung

(trägt der Runner ein)
