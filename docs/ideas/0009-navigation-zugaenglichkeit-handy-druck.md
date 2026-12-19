# 0009: Navigation, Zugänglichkeit, Handy und Druck

Status: Agent Ready · Value: 6 · Stand: 2026-12-19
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

(trägt der Runner ein)
