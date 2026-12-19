# 0013: Reisetipps für die Seite — Abfahrtszeit, Ausweichroute, Tanken

Status: Agent Ready · Value: 4 · Stand: 2026-12-19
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

(trägt der Runner ein)
