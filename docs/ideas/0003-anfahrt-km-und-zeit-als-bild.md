# 0003: Anfahrt — km und Fahrzeit ab Duisburg, als Bild wie bei ChristmasMarket

Status: Agent Ready · Value: 8 · Stand: 2026-12-19
Quelle: Diktat 2026-12-19, aus [Idee 0001](0001-kletterwochenende-grundidee.md)
Berührt: docs/recherche/anfahrt.md (neu), docs/ideas/README.md
Konflikte: –
Hängt ab von: –

## Idee

Wie weit ist es von Duisburg zur Base und von der Base zu den Felsen? Später soll das als Bild auf
die Seite: ein Streckenband wie bei ChristmasMarket (`~/code/devland/ChristmasMarket/index.html`,
Abschnitt „Route“, SVG mit Etappen und Beschriftungen wie „ca. 1¾ h · 140 km“). Diese Idee liefert
nur die Zahlen und eine Skizze des Bandes, die Seite selbst kommt mit [Idee 0004](0004-seite.md).

## Akzeptanzkriterien

- `docs/recherche/anfahrt.md` enthält:
  - Duisburg (Hbf) → Eisenach: km, Fahrzeit ohne Stau, typische Staustellen und Hauptroute
    (z. B. A44/A4 oder A45/A7), mit OSRM-Link und Quelle für die Staustellen.
  - Eisenach → jedes Gebiet aus Idee 0002 (mindestens Lauchagrund, Winterstein, Tambach-Dietharz,
    Felsen um Eisenach): km und Fahrzeit (OSRM, verlinkt), dazu der Parkplatz, falls bekannt.
  - eine Tabelle mit allen Strecken.
- Ein Textentwurf des Streckenbands: Reihenfolge der Punkte und Beschriftung jeder Teilstrecke
  im Stil „ca. 3¼ h · 300 km“, gerundet wie bei ChristmasMarket.
- Berechnet wird ab Eisenach (Zentrum), nicht ab einer privaten Adresse. Es gibt keine privaten Angaben.
- Unsicheres ist markiert, zum Beispiel ob ein Parkplatz zum Felsen passt.

## Offene Fragen

–

## Umsetzung

(trägt der Runner ein)
