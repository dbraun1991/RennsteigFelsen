# 0011: Sperrungen und Niveau in der Gebiets-Recherche nachziehen

Status: Umgesetzt · Value: 9 · Stand: 2026-12-19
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

Runner, 2026-12-19 (Welle 1 mit 0003 und 0005, Sub-Agent).

- Geändert: `docs/recherche/klettergebiete.md` — Spalte „Sperrung“ in der Vergleichstabelle (jede Zeile genau ein Wert, nie `frei`),
  neue Sektor-Zeilen Habichtskopf (`gesperrt bis 31.7.`, kvfl 2007) und Teufelsgrat (`unklar`), Hülloch `ganzjährig gesperrt` ⚠️
  (Verbot des Eigentümers, kvfl 2011); neuer Abschnitt 5 mit 5.1 „Nicht bekletterbar“ und 5.2 „Vor der Fahrt prüfen“
  (Links, Sperren 2027 voraussichtlich ab Mitte/Ende April bekannt, [Vorschlag]); Abschnitt 6 auf UIAA 5–6 / 7–8 ausgerichtet,
  kein Fels für einen gesperrten Zeitraum empfohlen. Überschrift von Abschnitt 6 bleibt (Anker aus `anfahrt.md`).
- Selbsttest: Links in den geänderten Dateien geprüft (extern per Abruf durch den Sub-Agenten, relativ und Anker per Skript) — grün.
  Bekannt nicht abrufbar und markiert: thecrag (403), old.lvth.de (500).
- Kriterien: Spaltenzahl per Skript geprüft; Inhalte aus 0002 per `git diff` geprüft (nur umgebaut, nichts verloren); jede Sperrung mit Quelle und Bezugsjahr.
- Nicht geprüft: aktuelle Sperrliste LV Thüringen, Zonen der Felsen, ob das Hülloch-Verbot (2011) noch gilt, Inhalte des Führers
  (Seitenzahlen als „S. ?“ zum Ergänzen), Zugehörigkeit der Orte zu den Landkreisen (⚠️).
- Folgepunkte: Anfrage beim Landesverband / bei der UNB (nach außen, nicht gemacht) → Rohidee 0012.
