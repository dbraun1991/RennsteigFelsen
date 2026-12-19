# 0003: Anfahrt — km und Fahrzeit ab Duisburg, als Bild wie bei ChristmasMarket

Status: Umgesetzt · Value: 8 · Stand: 2026-12-19
Quelle: Diktat 2026-12-19, aus [Idee 0001](0001-kletterwochenende-grundidee.md)
Berührt: docs/recherche/anfahrt.md (neu), docs/ideas/README.md
Konflikte: ADR 0007 (4 Personen) — gelöst: Kosten pro Kopf bei 4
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
- Spritkosten wie in Ges-use (Idee 0016 dort): Benzin, 7,5 l/100 km, aktueller Literpreis mit
  Quelle und Datum. Gerechnet werden Hin- und Rückfahrt plus die Fahrten vor Ort (jedes Gebiet einmal
  hin und zurück ab Eisenach, als Schätzung markiert). Ergebnis pro Auto und pro Kopf, und zwar für
  4 Personen in einem Auto und für 2 Autos mit je 2 Personen. **[Vorschlag]** Beide Varianten zeigen, weil
  noch nicht feststeht, wie viele Autos fahren.
- Berechnet wird ab Eisenach (Zentrum), nicht ab einer privaten Adresse. Es gibt keine privaten Angaben.
- Unsicheres ist markiert, zum Beispiel ob ein Parkplatz zum Felsen passt.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-19 (Welle 1 mit 0011 und 0005, Sub-Agent).

- Neu: `docs/recherche/anfahrt.md` — Duisburg Hbf → Eisenach (Markt): 324 km, ca. 3½ h ohne Stau über A 2/A 44 (OSRM),
  Alternative über A 4/A 45 354 km, ca. 3¾ h; Staustellen mit Quellen (ADAC Staubilanz 2025, A 45 im Ferienverkehr), A 44 noch
  lückenhaft (B 7/B 400). Eisenach → alle Gebiete aus 0002 mit km, Minuten, OSRM-Link, Parkplatz und „Passt der Parkplatz?“;
  Falkenstein als „nicht nutzbar“ markiert (Straße gesperrt). Tabelle aller Strecken, Textentwurf des Streckenbands
  (Rundung wie ChristmasMarket; Fächer statt Kette als [Vorschlag]). Spritkosten: 7,5 l/100 km, Super E10 1,842 €/l
  (ADAC, 16.12.2026) → ca. 120 € pro Auto; 4 in einem Auto ca. 30 € pro Kopf, 2 Autos à 2 ca. 60 € pro Kopf; Spalte 2,00 €/l für 2027.
- Selbsttest: Links geprüft (extern per Abruf durch den Sub-Agenten, ein toter Link ersetzt; relativ und Anker per Skript) — grün.
- Kriterien: alle erfüllt; Rechenweg im Dokument; keine privaten Angaben (ab Eisenach Markt, „Base bei Eisenach“).
- Nicht geprüft: Preis für Super E5 und aktueller Thüringer Preis (nur Stand Juli 2026 ⚠️), Fahrzeit mit Stau (Schätzung ⚠️),
  ob OSRM die neuesten A-44-Abschnitte kennt.
- Folgepunkte (nicht entschieden): Zahl und Verbrauch der Autos; Tageslabels im Band hängen am Tagesplan (Idee 0004).
  Reisetipps für die Seite → Rohidee 0013.
