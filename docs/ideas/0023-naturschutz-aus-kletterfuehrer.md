# 0023: Naturschutz-Zonen und Sperrzeiten aus dem neuen Kletterführer (S. 15) übernehmen

Status: Umgesetzt · Value: 10 · Stand: 2026-12-23
Quelle: Diktat 2026-12-19 (wörtlich): „naturschutz-zeiten.jpeg .. bitte als grundlage für naturschutz nutzen .. direkt aus dem frischen führer“
Berührt: docs/recherche/naturschutz-kletterfuehrer.md (neu), docs/recherche/klettergebiete.md, docs/recherche/termin.md, index.html, docs/ideas/README.md
Konflikte: ADR 0004/0010 (Urheberrecht, halböffentlich, keine personenbezogenen Daten) — gelöst: nur Fakten, **ohne Verweis auf den Führer**, Foto bleibt lokal (gitignored), kein Name, keine E-Mail · ADR 0007 (Sperrungen verbindlich) — gelöst: Führer ist jetzt Quelle für `frei`
Hängt ab von: Idee 0010 (ändert gerade index.html)

## Idee

Die Seite 15 des neuen Kletterführers liegt als Foto in `docs/naturschutz-zeiten.jpeg`. Sie ist nur
lokal vorhanden und nicht im Repo. Laut [ADR 0009](../adrs/0009-guide-page-15-is-the-closure-source.md)
ist sie ab jetzt die Hauptquelle für Naturschutz.

Nachtrag, Diktat 2026-12-19 (wörtlich): „ich würde bei den naturschutz-zeiten aber nicht auf den führer verweisen, weil die seite semi öffentlich im netz steht. Nur für freunde aber kein sichtschutz (passwort)“ → [ADR 0010](../adrs/0010-closure-data-without-guide-reference.md) ersetzt 0009: Die Daten kommen aus dem Führer, werden aber **ohne Verweis** auf ihn veröffentlicht. Bisher steht fast alles auf „unklar“, das soll sie ersetzen.

## Akzeptanzkriterien

- **Übertragung:** Das Foto wird gelesen und in `docs/recherche/naturschutz-kletterfuehrer.md` übertragen,
  jeweils mit Fels, Ort bzw. Tal in Klammern und Zeitraum:
  - Zone 1 (ganzjähriges Kletterverbot)
  - zeitlich befristete Verbote, mit Zeitraum und Zusatz wie „nordöstliche Wand“ oder „Plateau nicht betreten“
  - Zone 2 (Klettern erlaubt, Neutouren verboten)
  - die Regel „Alle nicht genannten Felsen: Zone 3“
  - der Hinweis „weitere Sperrungen am Fels ausgeschildert“

  Als Quelle steht nur „Stand 12/2026, vom Nutzer übermittelt“, ohne Titel und ohne Seitenzahl des Führers ([ADR 0010](../adrs/0010-closure-data-without-guide-reference.md)). Name und E-Mail der Kontaktperson werden nicht übernommen, es heißt nur
  „Naturschutzbeauftragter des DAV-Landesverbands Thüringen“. Das Foto wird nicht committet und nirgends verlinkt.
- **Abgleich mit den Felsen** aus `klettergebiete.md`. Jeder Fels bekommt Zone und Sperrstatus, Quelle ist der Führer.
  Achtung bei Namensgleichheit:
  - Der **Falkenstein im Ungeheuren Grund** (Friedrichroda/Tabarz) ist Zone 1. Er ist **nicht** der große
    Falkenstein im Schmalwassergrund bei Tambach-Dietharz. Die beiden werden sauber getrennt.
  - Das **Hülloch** (Schmalwassergrund) steht im Führer unter Zone 2, Klettern ist also erlaubt. Bisher steht es auf
    „ganzjährig gesperrt“ nach kvfl.com 2011. Laut ADR 0009 gilt der Führer, die alte Meldung bleibt als Fußnote.
  - Der Habichtskopf (Lauchagrund) steht doppelt: 1.1.–31.7. gesperrt und Zone 2. Beides wird übernommen.
  - Liegen im Schmalwassergrund und im Lauchagrund weitere Felsen der Zone 1 neben unseren Zielen, z. B.
    Backofenloch, Torstein, Nadelöhr oder Steinerner Gasthof, stehen sie ausdrücklich als „nicht bekletterbar“ in `klettergebiete.md`.
- **`klettergebiete.md`:** Die Spalte „Sperrung“ und die Abschnitte 5.1 und 5.2 werden aktualisiert. Felsen, die nicht
  genannt sind, werden `frei` (Zone 3, Stand 12/2026), mit dem Hinweis auf Schilder am Fels und
  „Ende April 2027 prüfen“. Die Empfehlung (UIAA 5–6, 7–8) wird angepasst.
- **`termin.md`:** Die Sperr-Matrix und die Spalte frei · gesperrt · unklar werden mit den neuen Zeiträumen neu gerechnet, ebenso die Top 3
  als **[Vorschlag]**. Ändert sich die Reihenfolge, steht der Grund dabei.
- **Seite (`index.html`):**
  - Klettertabelle, Karte (Pins und Popups) und Termin-Optionen zeigen den neuen Stand.
  - Zone-1-Felsen bekommen keinen Pin.
  - Der Abschnitt „Regeln und Sperrungen“ nennt die drei Zonen kurz, **ohne den Führer als Quelle zu nennen**.
    Es reicht „Stand Dezember 2026. Weitere Sperrungen sind am Fels ausgeschildert, vor der Fahrt (Ende April 2027) prüfen.“
  - Es gibt kein Foto der Buchseite.
- Abweichungen zwischen Führer und Webquellen werden in der Umsetzung aufgelistet. Die Umsetzung ist intern und darf den Führer nennen.
- Seite und `docs/recherche/` enthalten keinen Verweis auf den Führer an Sperrzeiten oder Zonen. Die Prüfung erfolgt per grep in der Nähe von „Sperr“ und „Zone“, das Ergebnis steht in der Umsetzung.
  Bestehende allgemeine Erwähnungen des Führers, etwa im Abschnitt „Kletterführer“, bleiben.
  Bekannte Stellen, die umformuliert werden müssen (Stand 2026-12-19, von der Hauptsitzung per grep gefunden):
  - `index.html`, etwa Zeilen 720, 726 und 764 („Sperrzeiten im Kletterführer prüfen“, „bevor Führer und Sperrliste es bestätigen“)
  - `docs/recherche/termin.md`, Zeilen 17, 165–167 und 271, darin auch die Bitte „Sperrzeiten im Führer S. ?“ (damit erledigt)
  - `docs/recherche/klettergebiete.md`, Zeile 92

  Der Ersatz lautet „vor der Fahrt prüfen“ bzw. „Ende April 2027 nachsehen, Schilder am Fels beachten“.
- Der Selbsttest ist grün. `git status` zeigt `docs/naturschutz-zeiten.jpeg` nicht an, weil die Datei ignoriert ist.

## Offene Fragen

–

## Umsetzung

2026-12-23, Runner (vom globalen Runner gestartet). Selbsttest (HTML-Parser) vorher und nachher **grün**.

**Geändert:**
- `docs/recherche/naturschutz-kletterfuehrer.md` (neu): Übertragung des Fotos — Zone 1 (24 Felsen, Altenstein als eine Zeile),
  7 befristete Verbote mit Zeitraum und Zusatz, Zone 2 (7 Felsen), Regel „alle nicht genannten Felsen: Zone 3“, Hinweis
  „weitere Sperrungen am Fels ausgeschildert“; dazu eine Zuordnungstabelle zu unseren Felsen. Quelle nur „Stand 12/2026, vom
  Nutzer übermittelt“, Kontakt nur als „Naturschutzbeauftragter des DAV-Landesverbands Thüringen“ (kein Name, keine E-Mail).
- `docs/recherche/klettergebiete.md`: Kopf (Quelle Stand 12/2026), Legende der Spalte „Sperrung“ (jetzt mit Zone), alle 9 Zeilen der
  Vergleichstabelle, Abschnitte 3.1–3.6 („Regeln und Sperrungen“), Abschnitt 5 neu (5.1 nicht bekletterbar inkl. Backofenloch, Torstein,
  Steinerner Gasthof, Ölsteinklippen, Haussteinklippen, Katzensprung, Salweidwand, Verborgenes Türmchen, Nadelöhr, Falkenstein im
  Ungeheuren Grund, Kleiner Falkenstein; befristete Sperren; 5.2 Prüfstellen + Zeiträume je Termin), Abschnitt 6 Empfehlung neu
  (Hülloch jetzt „starker Tag“, Wartburg-Felsen weiter nicht empfohlen, weil Existenz von Routen unbelegt), Abschnitt 7 Schlusssatz.
- `docs/recherche/termin.md`: Rahmen-Absatz und Hinweisbox, Abschnitt 5 (Matrix neu: 5 Zeiträume statt 3, 11 Zeilen statt 9 — Hangstein
  und Meisenstein in gesperrten/freien Teil getrennt; Teufelsgrat zählt als gesperrt, solange die NO-Wand gesperrt ist), Abschnitt 6
  (Routenzahlen je Zeitraum, Hülloch neu mit 5 Routen 7–8), Abschnitt 7 (Spalte frei · gesperrt · unklar für alle 27 Wochenenden neu,
  einzelne Gesamteindrücke angepasst, Schlussabsatz), Abschnitt 8 Top 3 **[Vorschlag]**: Reihenfolge unverändert, Grund steht dabei.
- `index.html`: Klettertabelle (Sperr-Spalte mit Zone, neue Zeile Felsen am Hülloch, Hinweis „Nicht in der Tabelle“ = Zone-1-Felsen),
  Fels-Karten (Lauchagrund, Meisenstein, Falkenstein, Wartburg; neue Karte Hülloch), Karte (SPERRUNG jetzt `zu`/`frei` mit ✓-Zeichen,
  neuer Pin Hülloch, Popups und Legende neu, Satz „Kein Fels ist frei“ ersetzt), Termin-Hinweisbox, Top-3-Karten, Matrix „Welcher Fels
  ist wann frei?“ (5 Zeiträume), Abschnitt „Regeln und Sperrungen“ (Stand-Satz, „Drei Zonen“, „Zeitweise gesperrt, jedes Jahr“),
  Abschnitt „Kletterführer“ (Satz über gesperrte/Zone-1-Felsen entfernt). Code-Kommentare mit `Idee 0023 / ADR 0010`.

**Kriterien:**
- Übertragung: Foto gelesen, alle Einträge übertragen, je mit Fels, Ort/Tal in Klammern bzw. Spalte und Zeitraum. Geprüft per Abgleich
  Foto ↔ Datei. Name/E-Mail: `grep -i "kemnitz\|k-n@"` über index.html, docs/recherche, README → kein Treffer. Foto: `git status` zeigt
  `docs/naturschutz-zeiten.jpeg` nicht (`.gitignore:4`), nirgends verlinkt.
- Abgleich: jeder Fels aus klettergebiete.md hat Zone + Sperrstatus. Falkenstein Schmalwassergrund (Zone 3, frei) ist ausdrücklich vom
  Falkenstein im Ungeheuren Grund und vom Kleinen Falkenstein (beide Zone 1) getrennt. Hülloch: Zone 2, frei; Meldung kvfl 2011 als
  Fußnote. Habichtskopf: gesperrt 1.1.–31.7. **und** Zone 2. Zone-1-Felsen in Lauchagrund und Schmalwassergrund als „nicht bekletterbar“.
- klettergebiete.md: Spalte, 5.1, 5.2 und Empfehlung (Abschnitt 6) aktualisiert; nicht genannte Felsen `frei` (Zone 3, Stand 12/2026)
  mit Hinweis auf Schilder und „Ende April 2027 prüfen“.
- termin.md: Matrix und frei · gesperrt · unklar neu gerechnet (Wochenenden 1–7: 7·4·0, 8–9: 8·3·0, 10–11: 9·2·0, 12–14: 10·1·0,
  15–27: 11·0·0); Top 3 als [Vorschlag], Reihenfolge gleich, Grund im Text.
- Seite: Tabelle, Karte, Termine zeigen den neuen Stand; kein Zone-1-Fels hat einen Pin (headless Chrome, `--dump-dom`: 6 Fels-Pins —
  Lauchagrund, Habichtskopf, Teufelsgrat, Meisenstein, Falkenstein, Hülloch — mit ✓/✕, Legende mit Stand-Satz). „Regeln und Sperrungen“
  nennt die drei Zonen und den Satz „Stand Dezember 2026. Weitere Sperrungen sind am Fels ausgeschildert, vor der Fahrt (Ende April 2027)
  prüfen.“ Kein Foto der Buchseite.
- Kein Führer-Verweis an Sperrzeiten/Zonen: `grep -n -i -C2 -E "sperr|zone" index.html docs/recherche/*.md | grep -i -E "führer|steinreich"`
  → verbleibende Treffer betreffen nur Routen/Absicherung („im Führer gebohrt“, „im Kletterführer nachschlagen“ für Routen, Ringabstände)
  und den allgemeinen Abschnitt „Kletterführer“; keiner nennt den Führer als Quelle für Sperrungen. Die bekannten Stellen
  (index.html „Sperrzeiten im Kletterführer prüfen“, „bevor Führer und Sperrliste es bestätigen“; termin.md Z. 17, 165–167, 271;
  klettergebiete.md Z. 92) sind umformuliert. Zusätzlich gefunden und umformuliert: index.html Abschnitt „Kletterführer“
  („welche Felsen als gesperrt oder Zone 1 markiert sind, steht dort“), klettergebiete.md 5.1 („welche Felsen als gesperrt oder Zone 1
  markiert sind … Seitenzahlen“), termin.md Rahmen („Sperrzeiten kommen … aus dem gedruckten Kletterführer“).
  **Hinweis:** Der vorgegebene Dateiname `naturschutz-kletterfuehrer.md` (und der Dateiname dieser Idee) enthält „kletterfuehrer“ und
  wird aus klettergebiete.md/termin.md verlinkt; von der Seite aus ist er nicht verlinkt → Rohidee 0025.
- Selbsttest grün; Inline-JS zusätzlich mit `node --check` geprüft; relative Links und Seitenanker geprüft (keine fehlenden).

**Abweichungen Führer (S. 15) ↔ Webquellen** (intern):
- Hülloch: kvfl.com 2011 „Eigentümer verbietet Betreten und Klettern“, thetopo „nicht immer erlaubt“ ↔ Führer Zone 2 (Klettern erlaubt).
- Habichtskopf: kvfl.com 2007 „bis 31. Juli, Beginn k. A.“ ↔ Führer 1.1.–31.7. und Zone 2.
- Teufelsgrat: kvfl.com 2007 Ausstiege von drei Wegen gesperrt, Zeitraum k. A. ↔ Führer 1.2.–15.7. nordöstliche Wand, Plateau des
  Schwalbennestes nicht betreten.
- Hangstein: kvfl.com 2013 Freigabe des NO-Hangsteins, Horst wechselt ↔ Führer NO-Hangstein jedes Jahr 1.3.–15.6. (Tal „Hansbachtal“).
- Falkenstein Schmalwassergrund: thecrag (Suchergebnis) „zeitlich befristete Sperrung“ an Brutplätzen ↔ Führer nicht genannt (Zone 3).
- Meisenstein: Web keine Angabe ↔ Führer mittlerer Teil 1.1.–30.6.
- Treppenstein: Web keine Angabe ↔ Führer Zone 2 („Sembachtal“).
- Felsen südlich der Wartburg: Web „Naturschutzgebiet“, Kletterverbot unklar ↔ Führer nicht genannt (Zone 3).
- Zone 2: DAV „nur bestehende Routen, nur bis zum Umlenker“ ↔ Führer „Klettern erlaubt, Neutouren verboten“ (kein Umlenker-Satz).
- Typische Brutzeiten DAV (andere Regionen, z. B. Wanderfalke 15.2.–30.6.) ↔ Führer-Zeiträume in Thüringen ab 1.1./1.2./1.3., Ende
  15.6. bis 31.7.
- Schlosspark Altenstein: DAV „Klettern verboten (Denkmalschutz)“ ↔ Führer Zone 1 für sechs benannte Felsen — gleiche Aussage.

**Nicht geprüft:** im echten Browser nicht angesehen (nur headless DOM, keine Sichtprüfung von Pins, Matrix und Handy-Ansicht); externe
Links nicht neu abgerufen (keine neuen URLs, nur bestehende wiederverwendet). Zuordnung „Hansbachtal“ = Hangstein bei Eisenach und
„Sembachtal“ = Treppenstein bei Winterstein nur über den Namen ⚠️ → Rohidee 0026. Welche Routen im gesperrten Teil des Meisensteins
bzw. an der Teufelsgrat-Nordostwand liegen: k. A.
