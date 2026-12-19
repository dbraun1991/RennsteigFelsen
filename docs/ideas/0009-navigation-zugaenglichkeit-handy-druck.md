# 0009: Navigation, Zugänglichkeit, Handy und Druck

Status: Umgesetzt · Value: 6 · Stand: 2026-12-19
Quelle: Hauptsitzung 2026-12-19, nach dem Vorbild Ges-use (Ideen 0022, 0025, 0036–0039, 0042 dort)
Berührt: index.html, docs/ideas/README.md
Konflikte: –
Hängt ab von: Idee 0004

## Idee

Was bei Ges-use in mehreren Schritten dazukam, soll hier gleich in einem Zug passieren.

## Akzeptanzkriterien

- **Sidebar:**
  - ab 64rem eine Sidebar, die beim Scrollen stehen bleibt
  - `aria-current` für den aktuellen Abschnitt
  - bei schmaler Breite eine Leiste mit Menü-Knopf
  - im Druck keine Navigation
- **Einklappbare Abschnitte:** Jede Überschrift klappt ihren Abschnitt ein und aus (Button mit
  `aria-expanded`). Die Karte passt sich beim Aufklappen neu ein. Springt man über die Sidebar
  zu einem eingeklappten Abschnitt, klappt er auf und landet richtig.
- **Skip-Link:** „Zum Inhalt springen“ ist das erste Element.
- **Kontraste:** Alle Text-Hintergrund-Paare erfüllen WCAG AA. Geprüft wird seitenweit, das Ergebnis
  steht in der Umsetzung als Zahl der Paare vorher und nachher.
- **Handy (390 px):**
  - kein horizontales Scrollen
  - der Grad ist in der Tabelle ganz sichtbar
  - Quellen eingeklappt als „Quellen (N)“
- **Druck:**
  - dunkel auf weiß
  - Bedienelemente ausgeblendet
  - alle Abschnitte aufgeklappt
  - lesbar auf A4
- Bedienziele sind mindestens 24 px groß.
- Der Selbsttest ist grün.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-19 (mit Helfer-Agent).

- Geändert: `index.html` (ca. +245/−8 Zeilen, Kommentare „Idee 0009: …“). Look, Inhalte, Sortierung, Karte, Streckenband und Termine bleiben.
- Sidebar: ab 64rem stehend (sticky), darunter Leiste mit Menü-Knopf „Abschnitte“ (44 px, `aria-expanded`, Escape/Klick schließt);
  `aria-current="location"` folgt dem Scrollen; im Druck ausgeblendet.
- Einklappbar: 8 Abschnitte, Button in der h2 mit `aria-expanded`/`aria-controls`; Karte ruft beim Auf-/Zuklappen `invalidateSize()`;
  Sprung über Sidebar, Textlinks, Popup-Links und `#hash` klappt auf und landet unter der Leiste (geprüft).
- Skip-Link „Zum Inhalt springen“ als erstes Element, Ziel `main#inhalt`.
- Kontraste (WCAG AA, seitenweit per Skript, mehrere Zustände): Bildschirm **6 von 39 Paaren fehlerhaft vorher → 0 von 35 nachher**;
  Druck **5 von 15 → 0 von 13**.
- Handy: 360/390 px ohne horizontales Scrollen; Grad-Spalte bei 390 px ganz sichtbar; Quellen eingeklappt als „Quellen (N)“
  (Termin-Abschnitt von „Quellen (7)“ auf die tatsächlichen 6 korrigiert).
- Druck: A4, dunkel auf weiß, Bedienelemente aus, alle Abschnitte und Quellen aufgeklappt, Tabellen passen (PDF geprüft, 14 Seiten).
- Bedienziele ≥ 24 px: 0 Verstöße bei 360 und 1280 px (bei 390 px ein Treffer nur durch Überdeckung der Leiste beim Scrollen).
- Selbsttest: `test -s index.html && python3 … HTMLParser` grün (vom Runner wiederholt), `node --check` auf alle 3 Skripte,
  Headless-Chrome ohne JS-Fehler (360/390/1280 px und Druck).
- Nicht geprüft: echtes Handy, echter Druckdialog, Silbentrennung (Headless-Chrome trennt nicht), Kacheln im Druck.
- Folgepunkte (nicht entschieden, → Rohidee 0020): Fußzeile „Quellen“ und h3 nicht einklappbar; Grad-Spalte bei 360 px 1 px zu breit;
  feste Fels-Spalte am Handy wie Ges-use 0039.
