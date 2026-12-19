# 0007: Karte — Base und Felsen mit Leaflet, farbig nach Art, Gruppen-Filter

Status: Agent Ready · Value: 7 · Stand: 2026-12-19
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

(trägt der Runner ein)
