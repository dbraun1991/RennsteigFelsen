# 0013: Reisetipps für die Seite — Abfahrtszeit, Ausweichroute, Tanken

Status: Umgesetzt · Value: 4 · Stand: 2026-12-23
Quelle: Runner, 2026-12-19, bei Idee 0003
Berührt: index.html, docs/recherche/anfahrt.md (nur falls Ausweichroute fehlt), docs/ideas/README.md
Konflikte: –
Hängt ab von: Idee 0004

## Idee

- Freitagnachmittag ist die A 2 im Ruhrgebiet zur Hauptzeit voll (ADAC Staubilanz, siehe `docs/recherche/anfahrt.md`):
  Abfahrtszeit oder Ausweichroute über A 4/A 45 als Tipp auf der Seite?
- Abseits der Autobahn tanken: im Juli 2026 laut ADAC ca. 24 ct/l günstiger (⚠️ Stand Juli 2026).
- Den Stand der A 44 (Kassel–Herleshausen) kurz vor der Fahrt prüfen.

## Akzeptanzkriterien

- Im Abschnitt „Anreise“ von `index.html` steht ein kleiner Kasten „Tipps für die Fahrt“ mit höchstens 4 Punkten:
  - Abfahrtszeit: Freitagnachmittag Ruhrgebiet meiden, mit Quelle aus `docs/recherche/anfahrt.md`.
  - Ausweichroute: A 4/A 45 als Alternative, mit km und Zeit aus anfahrt.md. Fehlen die Zahlen dort,
    rechnet der Runner sie mit OSRM nach und ergänzt sie in anfahrt.md.
  - Tanken abseits der Autobahn, mit dem Hinweis „Stand Juli 2026“ und Quelle.
  - A 44 Kassel–Herleshausen: kurz vor der Fahrt prüfen, mit Link.
- Es werden keine Zahlen erfunden, alles kommt aus `docs/recherche/anfahrt.md`.
- Der Selbsttest ist grün.

## Offene Fragen

–

## Umsetzung

2026-12-23 (Runner, vom globalen Runner gestartet)

- `index.html`, Abschnitt „Anreise“: unter dem Hinweis zum Streckenband ein Kasten `.hinweis.ruhig` „Tipps für die Fahrt“ mit 4 Punkten
  (Kommentar `Idee 0013`), vor „Sprit pro Kopf“.
  - Abfahrtszeit: Freitagnachmittag im Ruhrgebiet meiden; werktags 6–9 und 14–19 Uhr, A 2 Dortmund – Oberhausen unter den häufigsten
    Staus 2025 — Quelle ADAC Staubilanz 2025 (anfahrt.md, Abschnitt 1).
  - Ausweichroute: A 4/A 45/A 4, „ca. 3¾ h · 355 km ohne Stau“ (Beschriftung aus anfahrt.md, Abschnitt 3; OSRM-Link), dazu
    „13 min und 30 km mehr als über A 2 / A 44“ (Differenz 220 − 207 min und 354,3 − 324,2 km, nur gerechnet, nicht neu erhoben) und
    der Hinweis, dass A 4 und A 45 laut ADAC auch Stau-Schwerpunkte sind (anfahrt.md, Tabelle „Typische Staustellen“).
  - Tanken: E10 Thüringen Juli 2026 Autobahn 2,35 €/l, Straße 2,11 €/l, ca. 24 ct/l günstiger, „Stand Juli 2026 ⚠️“, Quelle
    ADAC Hessen-Thüringen (anfahrt.md, Abschnitt 5; dort nur Suchergebnis ⚠️).
  - A 44 Kassel – Herleshausen: kurz vor der Fahrt prüfen, Link VerkehrsRundschau 9.12.2024 (anfahrt.md, Abschnitt 1).
- `docs/recherche/anfahrt.md` nicht geändert: km und Zeit der Ausweichroute standen schon dort, kein OSRM-Nachrechnen nötig.

Prüfung:
- Selbsttest (`test -s index.html` + HTMLParser) grün.
- Kriterium 1: Kasten im Abschnitt `#anreise`, genau 4 Punkte — im Quelltext geprüft.
- Kriterium 2: jede Zahl mit anfahrt.md verglichen; neu ist nur die Differenz 13 min / 30 km (aus anfahrt.md gerechnet).
- Kriterium 3: Selbsttest grün.
- Links im Kasten: alle 4 per curl mit HTTP 200 erreichbar (2026-12-23).
- Im Browser nicht geprüft (Aussehen des Kastens, Handy-Ansicht).
