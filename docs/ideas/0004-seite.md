# 0004: Seite — Pitch-Seite „Langes Wochenende am Rennsteig“ wie Ges-use

Status: Umgesetzt · Value: 9 · Stand: 2026-12-19
Quelle: Diktat 2026-12-19, aus [Idee 0001](0001-kletterwochenende-grundidee.md)
Berührt: index.html (neu), vendor/leaflet-1.9.4/ (neu, Kopie aus Ges-use), start.sh (neu), favicon.svg (neu), .github/workflows/deploy-pages.yml (neu), README.md, AGENTS.md, docs/ideas/README.md
Konflikte: ADR 0007 (kein Trad, aber nicht ausdrücklich; Niveau 5–6/7–8; Sperrungen verbindlich) — gelöst: nur gebohrte Routen zeigen, kein Satz „kein Trad“, Sperrungen sichtbar · ADR 0006 (Technik) — gelöst: wie Ges-use
Hängt ab von: Idee 0002, Idee 0003, Idee 0005, Idee 0006, Idee 0011

## Idee

Eine Seite, mit der die Idee den anderen drei vorgestellt wird, ähnlich wie Ges-use
(`~/code/devland/Ges-use/index.html`). Machart nach [ADR 0006](../adrs/0006-static-page-like-ges-use.md):
eine statische `index.html`, Leaflet lokal, `start.sh`, GitHub Pages. Die Anfahrt wird als Bild
gezeigt, als Streckenband wie bei ChristmasMarket. Die Seite erfindet nichts, alles kommt aus
`docs/recherche/`.

## Akzeptanzkriterien

1. **Technik (ADR 0006):**
   - eine statische `index.html` mit HTML, CSS und JS inline, ohne Build
   - Leaflet 1.9.4 aus `~/code/devland/Ges-use/vendor/leaflet-1.9.4/` nach `vendor/leaflet-1.9.4/` kopiert, mit Lizenzdatei
   - `start.sh` nach dem Muster von Ges-use mit Port 8769, ausführbar
   - `.github/workflows/deploy-pages.yml` nach dem Muster von Ges-use, kopiert `index.html`, `favicon.svg`, `vendor` und gegebenenfalls `img` nach `_site/`
2. **Eigener Look:** Thüringer Wald und Porphyr, etwa Waldgrün, Porphyr-Rot und Fels-Grau. Nicht von Ges-use oder ChristmasMarket kopiert. Dazu ein passendes `favicon.svg`.
3. **Inhalt, in dieser Reihenfolge [Vorschlag]:**
   - **Aufhänger:** ein langes Wochenende Sportklettern am Rennsteig, zu viert, Base bei Eisenach. Der Termin ist offen.
   - **Auf einen Blick:** 4–5 Kacheln für Termin-Optionen, Anreise und Kosten, Base, Gebiete und Wetter.
   - **Anreise:** das Streckenband als Inline-SVG wie bei ChristmasMarket, mit Duisburg → Eisenach (Base) → Felsen. Die Teilstrecken sind beschriftet wie „ca. 3¼ h · 300 km“ (aus 0003). Darunter die Kosten pro Kopf bei 4 Personen in zwei Varianten: ein Auto oder zwei Autos.
   - **Klettern:** alle Felsen aus 0002 als **sortierbare Tabelle**, sortierbar mindestens nach Name, Grad-Spanne, Zahl der Routen, Zustieg und Fahrzeit ab Base. Die Grade sortieren richtig (5 < 5+ < 6- < 6 …). Gezeigt werden nur gebohrte Felsen. Felsen mit `mobile Sicherung nötig` fehlen oder sind ausgeblendet. Die Seite sagt dazu **nicht ausdrücklich** „kein Trad“ ([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)). Zu jedem Gebiet gibt es einen kurzen Text und die lohnenden Routen aus 0002, aufgeteilt in UIAA 5–6 und „für starke Tage“ 7–8.
     **Sperrungen:** Jede Zeile hat eine Spalte „Sperrung“ mit `frei`, `gesperrt von–bis` oder `unklar, vorher prüfen`. Ganzjährig gesperrte Felsen stehen nicht in der Tabelle, sondern nur in einem Hinweis. Kein gesperrter Fels wird für einen Termin empfohlen, an dem er gesperrt ist.
   - **Termin-Optionen** (aus 0005): die Kandidaten-Wochenenden mit Vor- und Nachteilen (Wetter, Sperrungen, Feiertage), dazu die Matrix, welche Felsen zu welchem Termin frei sind. Es wird nichts entschieden.
   - **Gut zu wissen:** Kletterregeln in Thüringen, Sperrzeiten und wo man sie kurz vor der Fahrt prüft (aus 0002 und 0011), gut sichtbar.
   - **Drumherum:** Regentag, Essen und Abend (aus 0006).
   - **Kletterführer:** „SteinReich Nordteil 1“ nur als Verweis, ohne Topos.
   - **Abschluss:** „Bist du dabei?“ ohne Formular und ohne Kontakt, wie Ges-use 0033.
4. **Handy:** ab 360 px Breite gut lesbar. Die Seite scrollt nicht horizontal, die Tabelle scrollt in sich.
5. **Quellen:** pro Abschnitt verlinkt, dazu ein Quellenblock. Bilder nur mit Lizenzangabe.
6. **Datenschutz:** keine personenbezogenen Daten, keine Namen, keine Adresse der Base. Auf der Karte und im Band steht nur „Base bei Eisenach“.
7. **README:** ein Abschnitt „Ansehen“ mit `./start.sh` und dem Live-Link https://dbraun1991.github.io/RennsteigFelsen/.
8. **AGENTS.md:** Die Struktur ist um `index.html`, `vendor/`, `start.sh` und `.github/` ergänzt.
9. **Selbsttest:** grün (siehe AGENTS.md, Runner settings).

Die Karte ist eine eigene Idee: [0007](0007-karte-leaflet-base-und-felsen.md).

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-19 (mit Helfer-Agent).

- Neu: `index.html` (statisch, CSS/JS inline, Kommentare zu ADR 0004/0006/0007), `vendor/leaflet-1.9.4/` (Kopie aus Ges-use mit
  LICENSE, `diff -r` ohne Unterschied; noch nicht eingebunden, Karte ist Idee 0007), `start.sh` (Port 8769, ausführbar),
  `favicon.svg` (Porphyrfels und Tanne auf Waldgrün), `.github/workflows/deploy-pages.yml` (wie Ges-use; `img` nur falls vorhanden).
  Geändert: `README.md` (Abschnitt „Ansehen“), `AGENTS.md` (Struktur).
- Inhalt in der Reihenfolge der Kriterien: Aufhänger, 5 Kacheln, Streckenband als Inline-SVG (eigene Hochkant-Variante fürs Handy)
  mit Beschriftungen aus 0003 („ca. 3½ h · 325 km“ statt des Beispiels aus dem Kriterium) und Kosten pro Kopf (1 Auto ca. 30 €,
  2 Autos ca. 60 €), sortierbare Felsen-Tabelle mit Spalte „Sperrung“ (nie `frei`), Karten je Gebiet mit Routen 5–6 / 7–8,
  Termin-Optionen mit Matrix und Top 3 als „Vorschlag der Recherche — nicht entschieden“, „Gut zu wissen“, Drumherum,
  Kletterführer nur als Verweis, „Bist du dabei?“ ohne Formular und Kontakt.
- Gebohrt/gesperrt (ADR 0007): Hangstein + Bärenfalle (Art `mobile Sicherung nötig`) fehlen ohne Kommentar; Treppenstein (Art k. A.)
  und Hülloch (`ganzjährig gesperrt`) nur im Hinweis „Nicht in der Tabelle“. Kein Satz „kein Trad“ (grep: 0 Treffer zu Trad/Keile/Friends).
- Selbsttest: `test -s index.html && python3 … HTMLParser` grün (vom Runner wiederholt). Dazu `node --check` auf das Inline-Skript,
  Unit-Test der Grad-Sortierung (5 < 5+ < 6- < 6 … < 10+, „k. A.“ immer unten), Klick-Sortierung in Headless-Chrome ohne JS-Fehler.
- Handy: Headless-Chrome bei 360 und 390 px ohne horizontales Scrollen, Tabellen scrollen in sich; Optik per Headless-Firefox-Screenshots.
- Quellen: je Abschnitt `<details>` plus Quellenblock; alle externen Links stammen aus `docs/recherche/`. Keine Fotos.
- Datenschutz: nur „Base bei Eisenach“, Fahrten ab Eisenach (Markt), Hinweis in einer Fußnote.
- Nicht geprüft: echtes Handy und Druck; der Workflow läuft erst nach einem Push (Push ist Sache des Nutzers).
- Folgepunkte (nicht entschieden, → Rohidee 0016): Hangstein trotz gebohrter Einzelrouten ausblenden? Treppenstein und Felsen
  südlich der Wartburg in Tabelle oder Hinweis? Spritkosten enthalten Fahrten zu Hangstein und Hülloch. README-Zeile „Stand: Recherche …“ ist veraltet.
