# 0023: Naturschutz-Zonen und Sperrzeiten aus dem neuen Kletterführer (S. 15) übernehmen

Status: Agent Ready · Value: 10 · Stand: 2026-12-19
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

(trägt der Runner ein)
