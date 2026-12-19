# 0002: Recherche — Klettergebiete um Eisenach, Lauchagrund, Winterstein, Tambach-Dietharz

Status: Umgesetzt · Value: 9 · Stand: 2026-12-19
Quelle: Diktat 2026-12-19, aus [Idee 0001](0001-kletterwochenende-grundidee.md)
Berührt: docs/recherche/klettergebiete.md (neu), docs/ideas/README.md
Konflikte: ADR 0004 (öffentlich, Urheberrecht des Kletterführers) — gelöst: nur öffentliche Quellen, Kletterführer nur als Verweis · ADR 0005 (nur gebohrt) — gelöst: Spalte „Art“, mobile Sicherung wird markiert, nicht empfohlen
Hängt ab von: –

## Idee

Die Gebiete aus dem Kletterführer mit öffentlichen Quellen vergleichen, damit wir entscheiden
können, welche Felsen wir an welchem Tag besuchen. Termin und Kletterniveau sind noch offen
(siehe Idee 0001), deshalb deckt die Recherche alle Grade und das ganze Jahr ab.

Wir klettern **nur gebohrte Routen** (Sportklettern, Vorstieg, 4 Personen, [ADR 0005](../adrs/0005-group-of-four-sport-climbing-date-open.md)).
Vorbild für Aufbau und Spalten: `~/code/devland/Ges-use/docs/recherche/klettern.md` (Idee 0014 dort).

**[Vorschlag]** Quellen: Arbeitskreis Klettern und Naturschutz Thüringen (AKN), DAV-Felsinfo,
thecrag.com, 27crags, Websites der Gemeinden, Naturschutz- und Forstbehörden.

## Akzeptanzkriterien

- `docs/recherche/klettergebiete.md` enthält mindestens die vier genannten Gebiete (um Eisenach,
  Lauchagrund, Winterstein, Tambach-Dietharz) und bei Bedarf weitere einzelne Felsen darin
  (z. B. Falkenstein bei Tambach-Dietharz). Jeder Name ist mit einer Quelle geprüft; falsche
  Schreibweisen sind korrigiert und vermerkt.
- Eine Vergleichstabelle mit diesen Spalten:
  - Gebiet bzw. Fels
  - Gestein
  - Höhe der Wände
  - ungefähre Zahl der Routen
  - Verteilung der Grade (grob, UIAA)
  - Absicherung (Bohrhaken, gemischt, mobil)
  - **Art**: genau eine von `Klettergarten gebohrt` · `teils gebohrt` · `mobile Sicherung nötig`
    (sobald Keile, Friends oder Schlingen nötig oder empfohlen sind)
  - Verteilung der Routen nach UIAA-Band, so weit bekannt: `bis 5` · `5+ bis 6` · `6+ bis 7` ·
    `7+ und mehr` (Zahlen oder „ungefähr“; fehlt es: „k. A.“)
  - Zustieg (Minuten)
  - Ausrichtung, Sonne und Schatten
  - Fahrzeit und Entfernung ab Eisenach (OSRM, verlinkt)
- Pro Gebiet ein kurzer Absatz mit Charakter, Eignung für den Vorstieg und Besonderheiten.
  Dazu, falls es dafür öffentliche Quellen gibt (z. B. thecrag, 27crags): bis zu 5 lohnende gebohrte Routen mit Grad und Länge.
  Thüringer Besonderheiten wie Abstände der Ringe oder Regeln zu Schlingen sind dabei genannt.
- Koordinaten (Parkplatz und Fels, WGS84) pro Gebiet bzw. Fels für die Karte (Idee 0007).
- Pro Gebiet die Regeln und Sperrungen, mit Monaten (wichtig für die Terminwahl, Idee 0005):
  - zeitliche Sperrungen (z. B. Brutzeiten von Wanderfalke und Uhu), mit Zeitraum
  - Zonen bzw. Kletterkonzepte
  - Magnesia, Toprope und Umlenker
  - Parken
- Dazu ein Abschnitt zu den allgemeinen Kletterregeln in Thüringen, mit Quelle.
- Es gibt einen Hinweis, wie aktuell Sperrungen sind und wo man sie kurz vor der Fahrt prüft.
- Am Ende steht eine **[Vorschlag]**-Empfehlung, welches Gebiet sich für welchen Tag eignet
  (z. B. für Anreise oder Abreise, kurzer Zustieg, Regenausweichziel). Entschieden wird nichts.
- Der Kletterführer wird nur als Verweis genannt (Seitenangabe ist erlaubt). Es werden keine
  Topos, Routenlisten oder Beschreibungen daraus übernommen.
- Jede Angabe hat eine Quelle (Link). Unsicheres ist als unsicher markiert.
- Es gibt keine privaten Angaben: Die Base heißt „Base bei Eisenach“, gerechnet wird ab Eisenach (Zentrum).

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-19.

- Neu: `docs/recherche/klettergebiete.md` — Quellenlage, Namensprüfung, Vergleichstabelle (alle geforderten Spalten),
  je Gebiet ein Absatz mit Koordinaten, Regeln und Sperrungen, allgemeine Regeln Thüringen, Hinweis zur Aktualität,
  [Vorschlag]-Tagesempfehlung, Verweis auf den Führer.
- Selbsttest (Forschungsidee): Links geprüft. Gelesen wurden DAV-Felsinfo, kvfl.com (48, 49, 50, 52, 767), thetopo.com,
  Wikipedia, Nominatim und OSRM. Nicht abrufbar und so im Text markiert: thecrag (HTTP 403 für automatischen Abruf, Seiten
  aus Suchergebnissen) und lvth.de (Serverfehler, nur als Text genannt, nicht verlinkt). kvfl 751 und der DAV-Artikel
  „Klettern und Vogelschutz“ sind nur aus Index bzw. Suchergebnis bekannt (⚠️).
- Kriterien:
  - Vier Gebiete plus Einzelfelsen (Hangstein/Bärenfalle, Felsen südlich der Wartburg, Lauchagrund, Meisenstein, Treppenstein,
    Falkenstein, Hülloch), Namen in Abschnitt 1 geprüft, korrigiert: Hangstein auf Ruhlaer Flur, „Tabarz“ → Bad Tabarz.
  - Tabelle mit allen Spalten und Art-Werten; fehlende Daten als „k. A.“ bzw. ⚠️.
  - Absatz je Gebiet; gebohrte Routen nur, wo öffentlich vorhanden (für den Falkenstein keine gefunden). Ringabstände und
    Schlingenregeln: öffentlich nicht gefunden, als Lücke vermerkt.
  - Koordinaten (Parkplatz, Fels) aus OpenStreetMap; wo nicht vorhanden, „k. A. ⚠️“ (Fels Lauchagrund, Meisenstein, Parkplatz Falkenstein/Hülloch).
  - Regeln und Sperrungen je Gebiet; Monate meist unbekannt → „unklar, vorher prüfen“ (nach ADR 0007). Allgemeine Regeln mit Quelle.
  - Abschnitt 5: Aktualität und wo prüfen. Abschnitt 6: [Vorschlag]-Empfehlung, nur für nicht gesperrte Termine.
  - Kletterführer nur als Verweis, nichts übernommen. Keine privaten Angaben; Fahrten ab Eisenach (Markt).
- Nicht geprüft: Stand vor Ort, Seitenzahlen im Führer (müssen aus dem gedruckten Buch ergänzt werden).
- Hinweis: Die öffentlichen Quellen sind alt (kvfl 2005–2015). Idee 0011 zieht Sperrungen und Niveau nach ADR 0007 nach.
