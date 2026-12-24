# Ideen — Backlog

**Eine Idee pro Datei**, nummeriert wie die ADRs: `NNNN-kebab-case.md`, vier Stellen, nie
umnummeriert, neue Ideen bekommen die nächste freie Nummer. Ideen sind lebendige Dokumente.
Sobald etwas **entschieden** ist, kommt es als ADR nach [../adrs/](../adrs/) und wird hier nur
verlinkt.

**Schnell ablegen geht vor Vollständigkeit:** Eine Rohidee darf aus Titel, Kopf und ein paar
Stichpunkten bestehen.

## Wie der Backlog funktioniert

- `Value` (0–10, 10 = am wertvollsten) und `Agent Ready` setzt **du oder die Hauptsitzung** ([ADR 0002](../adrs/0002-main-session-directs-the-backlog.md)).
  Die Hauptsitzung tut das nur, wenn keine Frage offen ist, sonst fragt sie. Sie schreibt keinen Code.
- Vor `Agent Ready` braucht die Idee **Akzeptanzkriterien** („Was ist fertig?“), und
  alle Konflikte sind gelöst (`Konflikte: ADR … (…) — gelöst: …`).
- Der **Runner** (zweites Terminal, `/runner`, [ADR 0001](../adrs/0001-idea-backlog-with-runner-agent.md)) nimmt die Agent-Ready-Idee mit dem höchsten
  Value. Bei Gleichstand nimmt er die ältere. Er arbeitet eine nach der anderen, bis keine mehr übrig ist; unter 50 % Auslastung (5 h)
  auch bis zu drei gleichzeitig über Sub-Agents, wenn sie keine Datei gemeinsam haben. Es läuft immer nur ein Runner (Sperre `.runner/lock`).
  Protokoll: [RUNNER.md](RUNNER.md).
- Der Runner entscheidet nichts und schreibt keine ADRs. Bei offenen Fragen, Konflikten oder
  fehlenden Kriterien setzt er `Klärung nötig` und schreibt die Frage in die Idee. Ist der Test
  rot, setzt er seine Änderungen zurück und bricht den Lauf ab.
- Mit git committet er jede fertige Idee einzeln (pushen machst du); ohne git sichert er Dateien in `.runner/backup/`.
- Eine Idee, die von einer unfertigen Idee abhängt, wird übersprungen.
- Vor jeder neuen Idee prüft er die Auslastung (5 h unter 80 %, Woche unter 60 %), damit für
  die Hauptsitzung genug übrig bleibt.

**Status:** Rohidee → Agent Ready → In Arbeit → Umgesetzt · außerdem Klärung nötig, Verworfen.

```mermaid
stateDiagram-v2
  state "Agent Ready" as AgentReady
  state "In Arbeit" as InArbeit
  state "Klärung nötig" as Klaerung
  [*] --> Rohidee
  Rohidee --> AgentReady: du oder Hauptsitzung (Kriterien da, Konflikte gelöst)
  AgentReady --> Klaerung: Runner, offene Frage oder Konflikt
  AgentReady --> InArbeit: Runner nimmt sie
  InArbeit --> Umgesetzt: Test grün
  InArbeit --> Klaerung: Test rot, zurückgesetzt
  Verworfen
```

Ein Lauf des Runners:

```mermaid
flowchart TD
  S(["/runner"]) --> L{"Auslastung 5 h unter 80 %<br/>und Woche unter 60 %?"}
  L -- nein --> Z
  L -- ja --> W{"Agent-Ready-Idee übrig,<br/>deren Abhängigkeiten umgesetzt sind?"}
  W -- nein --> Z([Ende])
  W -- ja --> H["höchster Value,<br/>bei Gleichstand die ältere"]
  H --> K{"Frage, Konflikt oder<br/>fehlende Kriterien?"}
  K -- ja --> KN["Klärung nötig,<br/>Frage in die Idee"]
  KN --> W
  K -- nein --> U[umsetzen, Test]
  U -- grün --> G["Umgesetzt (git: Commit)"]
  G --> L
  U -- rot --> R["zurücksetzen, Klärung nötig"]
  R --> A([Lauf abgebrochen])
```

---

## Agent Ready

| # | Idee | Value | Hinweis |
|---|---|---|---|

## In Arbeit

| # | Idee | Value | Seit |
|---|---|---|---|

## Klärung nötig

| # | Idee | Value | Frage |
|---|---|---|---|
| [0008](0008-grad-verteilung-mini-balken.md) | Grad-Verteilung als Mini-Balken mit Tooltip | 6 | Welche UIAA-Bänder als „unser Bereich“? Kriterium (5+–7) passt nicht zu ADR 0007 (5–6, starke Tage 7–8) |

## Rohideen

| # | Idee | Value | Hinweis |
|---|---|---|---|
| [0001](0001-kletterwochenende-grundidee.md) | Langes Kletterwochenende im Thüringer Wald (Sammelidee) | – | aufgeteilt in 0002–0010; offen: Termin, Niveau (später in der Gruppe) |
| [0012](0012-sperrungen-2027-anfragen.md) | Sperrungen 2027 direkt anfragen, Ende April nachsehen | – | Runner bei 0011; nach außen, Nutzer entscheidet |
| [0015](0015-drumherum-2027-nachpruefen.md) | Drumherum: Öffnungszeiten 2027, Hallen-Radius, Kletterladen | – | Runner bei 0006 |
| [0016](0016-seite-felsauswahl-nachschaerfen.md) | Seite: Felsauswahl nachschärfen (Hangstein, Treppenstein, Wartburg-Felsen), README-Stand | – | Runner bei 0004 |
| [0017](0017-karte-nachschaerfen.md) | Karte nachschärfen: Sperr-Zeichen, Lauchagrund-Pins, Koordinaten aus dem Führer | – | Runner bei 0007 |
| [0018](0018-anreise-abreise-zeiten.md) | An- und Abreisezeit, Feiertags-Donnerstag, Weltkindertag | – | Runner bei 0014 |
| [0019](0019-nachfragen-formulierung-adr-0008.md) | „Bei der Behörde nachfragen“ an ADR 0008 anpassen | – | Runner bei 0014; Widerspruch zu ADR 0008 |
| [0020](0020-seite-feinschliff-handy-tabelle.md) | Feinschliff: Fels-Spalte am Handy fest, Fußzeile/h3 einklappbar? | – | Runner bei 0009 |
| [0024](0024-kopfbild-auswahl-und-doku.md) | Kopfbild: Fotoauswahl prüfen (Verbotsschild), img/ in AGENTS/README | – | Runner bei 0010 |
| [0025](0025-dateiname-ohne-fuehrer-verweis.md) | Dateiname `naturschutz-kletterfuehrer.md` verrät die Quelle (ADR 0010) | – | Runner bei 0023 |
| [0026](0026-sperr-zuordnung-nachpruefen.md) | Sperrliste ↔ unsere Felsen nachprüfen (Hansbachtal, Sembachtal, gesperrte Teile) | – | Runner bei 0023 |

## Umgesetzt

| # | Idee | Value | Datum · Ergebnis |
|---|---|---|---|
| [0013](0013-reisetipps-abfahrt-tanken.md) | Reisetipps: Abfahrtszeit, Ausweichroute, Tanken | 4 | 2026-12-23 · Kasten „Tipps für die Fahrt“ in „Anreise“ (4 Punkte, Zahlen aus `anfahrt.md`) |
| [0021](0021-base-pin-wutha.md) | Karte: Base-Pin 🏠 nach Wutha | 7 | 2026-12-23 · 🏠 auf Ortskern Wutha (50.952, 10.396, OSM place); Popup/Legende „Base in Wutha (bei Eisenach)“, Hinweis Fahrzeiten ab Eisenach (Zentrum) |
| [0023](0023-naturschutz-aus-kletterfuehrer.md) | Naturschutz-Zonen und Sperrzeiten (Stand 12/2026) übernehmen | 10 | 2026-12-23 · `naturschutz-kletterfuehrer.md` neu; fast alles `frei`, befristet gesperrt: NO-Hangstein, Meisenstein-Mitte, Habichtskopf, Teufelsgrat-NO-Wand; Hülloch frei (Zone 2); Top 3 unverändert |
| [0010](0010-kopfbild-freie-fotos.md) | Kopfbild mit freien Fotos, lokal | 5 | 2026-12-19 · 6 Commons-Fotos (CC BY/BY-SA), 2,3 MB, Slideshow 6 s mit Pause |
| [0009](0009-navigation-zugaenglichkeit-handy-druck.md) | Sidebar, einklappbar, Skip-Link, Kontraste, Handy, Druck | 6 | 2026-12-19 · Kontrastfehler 6 → 0 (Druck 5 → 0), Druck A4 geprüft |
| [0014](0014-termine-ohne-feiertag.md) | Termin-Optionen Fr–Mo mit Workation (ADR 0008) | 7 | 2026-12-19 · 27 Wochenenden; Top 3 [Vorschlag]: 3.–6.9., 25.–28.6., 14.–17.5. |
| [0007](0007-karte-leaflet-base-und-felsen.md) | Karte: Base 🏠 und Felsen, Leaflet, Gruppen-Filter | 7 | 2026-12-19 · 14 Pins, Gruppen-Filter, Legende; Felsen-Pins meist am Parkplatz ⚠️ |
| [0004](0004-seite.md) | Seite wie Ges-use: Anfahrt als Band, Klettertabelle, Termin-Optionen | 9 | 2026-12-19 · `index.html`, `start.sh` (Port 8769), Workflow; Hangstein ausgeblendet (mobile Sicherung) |
| [0006](0006-recherche-drumherum-regentag-essen.md) | Recherche: Drumherum (Regentag, Essen, Abend) | 6 | 2026-12-19 · `docs/recherche/drumherum.md`; Halle nur in Erfurt (55 min), kein Kletterladen gefunden ⚠️ |
| [0011](0011-sperrungen-nachpruefen.md) | Sperrungen und Niveau in der Gebiets-Recherche nachziehen | 9 | 2026-12-19 · Spalte „Sperrung“, Abschnitte 5.1/5.2 in `klettergebiete.md`; Hülloch ganzjährig gesperrt ⚠️ |
| [0003](0003-anfahrt-km-und-zeit-als-bild.md) | Anfahrt: km, Zeit, Spritkosten ab Duisburg, Streckenband wie ChristmasMarket | 8 | 2026-12-19 · `docs/recherche/anfahrt.md`; ca. 3½ h · 325 km, ca. 30 € (1 Auto) bzw. 60 € (2 Autos) pro Kopf |
| [0005](0005-recherche-termin-optionen.md) | Recherche: Termin-Optionen 2027 (Mai/Juni oder 2. Jahreshälfte) | 8 | 2026-12-19 · `docs/recherche/termin.md`; Top 3 [Vorschlag]: 18.–20.9., 27.–30.5., 6.–9.5. |
| [0002](0002-recherche-klettergebiete.md) | Recherche: Klettergebiete, Regeln, Sperrungen | 9 | 2026-12-19 · `docs/recherche/klettergebiete.md`; öffentliche Quellen dünn und alt, Sperrungen meist „unklar“ |

## Verworfen

| # | Idee | Grund |
|---|---|---|

---

## Hintergrund (kein Backlog)

| Datei | Inhalt |
|---|---|
| [RUNNER.md](RUNNER.md) | Protokoll des Runner-Agenten (in allen Projekten gleich) |

## Vorlage

```markdown
# NNNN: Titel der Idee

Status: Rohidee · Value: – · Stand: YYYY-MM-DD
Quelle: Diktat YYYY-MM-DD / ADR … / Runner, YYYY-MM-DD, bei Idee NNNN
Berührt: – (Dateien, die eine Umsetzung ändert, z. B. index.html)
Konflikte: – (z. B. ADR 0002 (…) — gelöst: …)
Hängt ab von: – (z. B. Idee 0006)

## Idee

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

## Umsetzung

(trägt der Runner ein)
```
