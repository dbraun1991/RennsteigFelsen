# 0021: Karte — Base-Pin 🏠 nach Wutha setzen

Status: Umgesetzt · Value: 7 · Stand: 2026-12-23
Quelle: Diktat 2026-12-19 (wörtlich): „satze das home bitte bei "Wutha" in der karte“
Berührt: index.html, docs/ideas/README.md
Konflikte: ADR 0004 (keine Adresse der Base) — gelöst: Pin auf den Ortskern von Wutha, keine Straße, keine Hausnummer
Hängt ab von: Idee 0010 (ändert gerade index.html)

## Idee

Die Base liegt nicht in Eisenach selbst, sondern bei **Wutha** (Ortsteil von Wutha-Farnroda, östlich
von Eisenach). Auf der Karte soll das 🏠 dort stehen statt auf dem Markt in Eisenach (Idee 0007).

## Akzeptanzkriterien

- Das 🏠 auf der Karte steht auf dem **Ortskern von Wutha**, also auf der Ortsmitte laut OSM/Nominatim.
  Es steht nicht auf einer Straße oder einem Haus. Die Koordinate hat höchstens 3 Nachkommastellen, das sind etwa 100 m.
- Popup und Legende nennen die Base „Base in Wutha (bei Eisenach)“ o. Ä. und verlinken wie bisher.
- `maxBounds` und der Startausschnitt der Karte enthalten Wutha und alle Felsen.
- **Fahrzeiten:** Die Zeiten ab Base auf der Seite sind ab Eisenach (Zentrum) gerechnet. Bis
  [Idee 0022](0022-fahrzeiten-ab-wutha.md) entschieden ist, steht im Popup des 🏠 bzw. an den
  Fahrzeiten ein kurzer Hinweis „Fahrzeiten ab Eisenach (Zentrum) gerechnet“. Es werden keine
  Abweichungen geschätzt.
- Der übrige Text der Seite bleibt „Base bei Eisenach“, nur die Karte wird präzisiert.
- Es gibt keine Adresse, keinen Straßennamen und keine Namen.
- Der Selbsttest ist grün.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-23.

- `index.html`, Karten-Skript (`ORTE`): Base-Pin von Eisenach Markt (50.97470, 10.31976) auf den Ortskern von Wutha
  **50.952, 10.396** gesetzt — Nominatim-Treffer `place=village` „Wutha, Wutha-Farnroda“ (50.9524890, 10.3958743), auf
  3 Nachkommastellen gerundet (ca. 100 m). Name „Base in Wutha (bei Eisenach)“, Popup-Text „Pin auf dem Ortskern von
  Wutha. Fahrzeiten ab Eisenach (Zentrum) gerechnet.“, Link „Anreise“ wie bisher. Kommentare (ADR 0004 + Idee 0021) und
  das `aria-label` der Kartenbox angepasst.
- Selbsttest grün (HTML-Parser); zusätzlich alle Inline-Skripte mit `node --check` geprüft: ok.

Kriterien:
- Ortskern laut OSM/Nominatim, keine Straße/Hausnummer, 3 Nachkommastellen: Koordinate aus dem `place`-Knoten, nicht aus
  einer Adresse — geprüft per Nominatim-Abfrage.
- Popup und Legende: beide nehmen `name` aus `ORTE` → „Base in Wutha (bei Eisenach)“; Link unverändert — im Code geprüft.
- `maxBounds` und Startausschnitt: beide werden aus `ORTE` berechnet (`grenzen` bzw. Base + Felsen am Handy), enthalten
  also Wutha und alle Felsen automatisch; Wutha liegt ohnehin zwischen Eisenach und den Felsen — im Code geprüft.
- Fahrzeiten-Hinweis: im Popup des 🏠; die Meta-Zeile unter der Karte sagt weiter „Fahrzeiten ab Eisenach Markt“. Keine
  Zeiten geändert oder geschätzt.
- Übriger Text (Streckenband, Kacheln, Tabelle, Meta-Beschreibung) bleibt „Base bei Eisenach“ — `git diff` zeigt nur
  Karten-Stellen.
- Keine Adresse, keine Straße, keine Namen.

Nicht geprüft: Darstellung im Browser (Pin-Lage auf den Kacheln, Popup, Legende) — im Browser nicht geprüft.
