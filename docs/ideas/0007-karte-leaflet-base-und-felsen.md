# 0007: Karte — Base und Felsen mit Leaflet, farbig nach Art, Gruppen-Filter

Status: Umgesetzt · Value: 7 · Stand: 2026-12-19
Quelle: Hauptsitzung 2026-12-19, nach dem Vorbild Ges-use (Ideen 0017, 0021, 0031, 0040 dort)
Berührt: index.html, docs/ideas/README.md
Konflikte: ADR 0006 (Leaflet lokal) — gelöst: Leaflet aus vendor/
Hängt ab von: Idee 0004

## Idee

Eine Karte auf der Seite, wie bei Ges-use: Base bei Eisenach als 🏠, die Felsen, Hallen und
Ausflugsziele als Pins, farbig nach Gruppe, verschiebbar und zoombar.

## Akzeptanzkriterien

- Die Karte nutzt Leaflet aus `vendor/leaflet-1.9.4/` ([ADR 0006](../adrs/0006-static-page-like-ges-use.md)) und
  verhält sich wie bei Ges-use (ADR 0005 dort):
  - Ziehen mit Trägheit, Zoom-Knöpfe und Pinch-Zoom
  - Mausrad-Zoom erst nach einem Klick in die Karte
  - `maxBounds`
  - sichtbare OSM-Attribution
- **Pins:**
  - die Base als 🏠, gesetzt auf Eisenach-Zentrum, nicht auf eine private Adresse
  - Felsen (Koordinaten aus 0002)
  - Kletterhallen und Regentag-Ziele (aus 0006), falls vorhanden
- Die Pins sind farbig nach Gruppe. Jede Gruppe lässt sich per Checkbox ein- und ausblenden, dazu gibt es „Alle an/aus“.
- Popup je Pin: Name, Fahrzeit ab Base, Sperrung (`frei`, `gesperrt von–bis` oder `unklar`) und ein Link zum Abschnitt auf der Seite.
- Felsen mit zeitweiser Sperrung tragen am Pin ein sichtbares Zeichen, z. B. einen Rand oder ein Symbol, und die Legende erklärt es ([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)). Ganzjährig gesperrte Felsen bekommen keinen Pin.
- Eine Legende, deren Einträge den Pin zoomen und öffnen, wie bei Ges-use 0040.
- Am Handy (390 px) überlappen sich keine Pins mehr, sobald man nah genug herangezoomt hat.
  Mit einem Finger scrollt die Seite, die Karte bewegt sich dabei nicht.
- Der Selbsttest ist grün.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-19 (mit Helfer-Agent).

- Geändert: `index.html` — Karte „Alles auf einer Karte“ im Abschnitt Überblick (`#karte`), Leaflet aus `vendor/leaflet-1.9.4/`
  (kein CDN, grep geprüft), Gruppen-Checkboxen mit „Alle an/aus“, Legende, Hinweistext, `file://`-Hinweis und `noscript`.
- Pins (14): 🏠 „Base bei Eisenach“ auf dem Markt; Felsen Lauchagrund (übrige), Habichtskopf, Teufelsgrat (alle ⚠️ am Parkplatz
  Massemühle, ab Zoom 12 im Kreis auseinandergezogen), Meisenstein (⚠️ am Gasthaus), Falkenstein (am Fels); Hallen Nordwand und
  BLOCKPARK (Erfurt); sechs Regentag-Ziele. Ohne Pin: Felsen südlich der Wartburg (keine Koordinate), Treppenstein (nicht in der
  Tabelle), Hülloch (ganzjährig gesperrt, ADR 0007), Hangstein (wie in der Tabelle ausgeblendet). Im Hinweis unter der Karte genannt.
- Sperrung am Pin: ✕ für `gesperrt von–bis` (Habichtskopf), ? für `unklar`; Legende erklärt beides, nirgends `frei`.
- Selbsttest: `test -s index.html && python3 … HTMLParser` grün (vom Runner wiederholt), `node --check` auf beide Inline-Skripte.
  Headless-Chrome bei 360, 390 und 1280 px: Karte lädt, keine JS-Fehler, kein horizontales Scrollen; Mausrad erst nach Klick,
  Trägheit, Zoom-Knöpfe, Pinch, `maxBounds`, OSM-Attribution, Checkboxen (1/3/14 Marker), Legende zoomt (≥ 15) und öffnet das Popup,
  keine Überlappung ab Zoom 15 (Geometrie-Test).
- Handy: Ein Finger scrollt die Seite; erst nach einem Tipp in die Karte bewegt ein Finger die Karte, wie bei Ges-use 0046 / ADR 0005 dort.
- Nicht geprüft: echte Touch-Gesten auf einem Handy (nur emuliert), Animationen nach Augenmaß.
- Folgepunkte (nicht entschieden, → Rohidee 0017): ?-Zeichen zusätzlich zum ✕; drei Pins auf einem Punkt oder ein Lauchagrund-Pin;
  Ein-Finger-Verhalten streng auslegen?; BLOCKPARK nur auf der Karte; Eisenach-Pins um 🏠 auffächern; Koordinaten aus dem Führer.
