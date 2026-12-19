# 0021: Karte — Base-Pin 🏠 nach Wutha setzen

Status: Agent Ready · Value: 7 · Stand: 2026-12-19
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
  Fahrzeiten ein kurzer Hinweis „Fahrzeiten ab Eisenach gerechnet, ab Wutha ca. 10 min weniger/mehr“.
  Die Richtung wird pro Fels nicht geraten: Ein allgemeiner Hinweis „ab Eisenach gerechnet“ genügt.
- Der übrige Text der Seite bleibt „Base bei Eisenach“, nur die Karte wird präzisiert.
- Es gibt keine Adresse, keinen Straßennamen und keine Namen.
- Der Selbsttest ist grün.

## Offene Fragen

–

## Umsetzung

(trägt der Runner ein)
