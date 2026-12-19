# 0014: Termin-Optionen: jedes Wochenende Fr–Mo, Feiertag nicht nötig

Status: Umgesetzt · Value: 7 · Stand: 2026-12-19
Quelle: Runner, 2026-12-19, bei Idee 0005
Berührt: docs/recherche/termin.md, index.html, docs/ideas/README.md
Konflikte: ADR 0007 (Sperrungen verbindlich) — gelöst: Sperr-Matrix für alle Kandidaten
Hängt ab von: Idee 0004

## Idee

- `docs/recherche/termin.md` zählt nur lange Wochenenden mit Feiertag. Im Juni, Anfang Juli und Anfang September gibt es keine.
- Sollen Wochenenden mit einem Urlaubstag (Fr oder Mo) dazukommen? Nach den Sperrzeiten (ab August, siehe
  `docs/recherche/klettergebiete.md` 5.2) wären mehr Felsen wahrscheinlich offen.
- Für Kandidat D (18.–20.9., Feiertag nur in Thüringen) braucht man aus NRW einen Urlaubstag am Montag.

Diktat 2026-12-19 (wörtlich): „Geh bitte von Fr und Mo aus. Diese Tage sind dann per Definition Workation oder Ähnliches“ → [ADR 0008](../adrs/0008-weekend-fri-to-mon-with-workation-no-inquiries.md).

Nachtrag, Diktat 2026-12-19 (wörtlich): „Es kann auch ein normales wochenende sein - mit lang meine ich nur, dass wir es lang machen, nicht, dass es feirtag-lang seinmuss“

## Akzeptanzkriterien

- `docs/recherche/termin.md` rechnet nach dem Modell aus ADR 0008: Jeder Kandidat geht von **Fr bis Mo**.
  Fr und Mo sind Workation an der Base, Sa und So sind volle Klettertage. Ein Feiertag am Fr oder Mo
  ist ein zusätzlicher voller Klettertag. Die bisherigen Kandidaten A–E werden auf dieses Modell umgestellt.
- Die Kandidaten umfassen **alle Wochenenden von Mai bis Oktober 2027**, kompakt in einer Tabelle:
  - Datum (Fr–Mo)
  - volle Klettertage (2 oder 3)
  - Feierabend-Klettern Fr/Mo: Sonnenuntergang aus Abschnitt 4, ab etwa 17 Uhr
  - Ferien in NRW und Thüringen
  - Zahl der Felsen, die frei, gesperrt oder unklar sind
  - Gesamteindruck
- Die **Sperr-Matrix** (Abschnitt 5) fasst die Wochenenden nach Monat oder Zeitraum zusammen, wenn die
  Sperrlage gleich ist. Sie gilt weiter verbindlich ([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)). Der Hinweis
  „Ende April 2027 nachsehen und Sperrzeiten im Kletterführer prüfen“ ist gut sichtbar.
- Ein **normales Wochenende ist gleichwertig**. „Lang“ heißt nur, dass wir Fr–Mo bleiben, und nicht, dass ein
  Feiertag dabei sein muss. Ein Feiertag zählt höchstens als kleiner Bonus (ein Klettertag mehr). Den Ausschlag
  geben Sperrungen, Wetter, Tageslicht und Ferien bzw. voller Fels. *(Nachtrag nach der Umsetzung, von der
  Hauptsitzung geprüft: erfüllt. Platz 1 (3.–6.9.) und Platz 2 (25.–28.6.) sind normale Wochenenden.)*
- Die Top 3 als **[Vorschlag]** werden neu bewertet, mit mindestens einem Termin im Mai/Juni und
  einem in der 2. Jahreshälfte. Entschieden wird nichts.
- Auf der Seite (`index.html`, Abschnitt Termin-Optionen) steht das neue Modell: „Fr und Mo arbeiten
  wir von der Base aus“ o. Ä. in einem Satz. Dazu die neuen Top 3 und die verdichtete Matrix.
- Es gibt keine Anfragen an Verbände oder Behörden (ADR 0008).
- Der Selbsttest ist grün.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-19 (mit Helfer-Agent).

- `docs/recherche/termin.md`: Modell Fr–Mo nach ADR 0008 oben erklärt (keine Anfragen); A–E umgestellt (A 7.–10.5. und C 28.–31.5.
  je 2 Klettertage, B Pfingsten 14.–17.5. und E 29.10.–1.11. je 3, D 17.–20.9. 2 bzw. 3 ⚠️); Tabelle aller 27 Wochenenden Fr–Mo
  (30.4.–3.5. bis 29.10.–1.11.) mit Klettertagen, Feierabend-Licht (Sonnenuntergang selbst gerechnet, gegen §4 geprüft ±2 min ⚠️),
  Ferien, Felsen frei/gesperrt/unklar, Gesamteindruck; Sperr-Matrix verdichtet auf Mai/Juni · Juli · Aug–Okt (nie `frei`);
  Hinweis „Ende April 2027 nachsehen und Sperrzeiten im Kletterführer prüfen“ an drei Stellen. Top 3 [Vorschlag]: 1. Fr 3.–Mo 6.9.
  (Ausweich 10.–13.9.), 2. Fr 25.–Mo 28.6., 3. Pfingsten Fr 14.–Mo 17.5.
- `index.html`: Abschnitt Termin-Optionen neu (Satz zum Modell, Hinweis-Box, drei Karten, Matrix mit drei Spalten, Quellen inkl. ADR 0008);
  dazu Kachel „Termin“ und die Prüfliste in „Regeln und Sperrungen“ angepasst, damit sich die Seite nicht widerspricht.
- Selbsttest: `test -s index.html && python3 … HTMLParser` grün (vom Runner wiederholt), `node --check` auf beide Skripte,
  Headless-Chrome bei 360/390/1280 px ohne JS-Fehler und ohne horizontales Scrollen, Karte lädt. Wochentage per Skript geprüft.
  Neue Links mit HTTP 200 geprüft.
- Nicht geprüft: Anker zu `termin.md` auf GitHub (erst nach Push), echter Browser von Hand.
- Folgepunkte (nicht entschieden): An- und Abreisezeit, Feiertags-Donnerstag, Weltkindertag bei Arbeit für NRW → Rohidee 0018;
  Formulierung „bei der Naturschutzbehörde nachfragen“ auf Seite und in `klettergebiete.md` 5.2 passt nicht zu ADR 0008 → Rohidee 0019;
  Auflage des Kletterführers (2017/18 oder neu?) und Seitenzahl der Sperrzeiten fehlen noch.
