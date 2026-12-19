# 0010: Kopfbild mit freien Fotos (CC), lokal im Repo

Status: Umgesetzt · Value: 5 · Stand: 2026-12-19
Quelle: Hauptsitzung 2026-12-19, nach dem Vorbild Ges-use (Ideen 0029, 0034, 0043 dort, ADR 0008 dort)
Berührt: index.html, img/ (neu), docs/recherche/bilder.md (neu), .github/workflows/deploy-pages.yml (nur falls img/ noch fehlt), docs/ideas/README.md
Konflikte: –
Hängt ab von: Idee 0004

## Idee

Ein Kopfbild bzw. eine kleine Slideshow mit freien Fotos der Felsen und des Thüringer Waldes, etwa
Falkenstein, Lauchagrund, Wartburg und Rennsteig.

## Akzeptanzkriterien

- **Bilder:** 4–8 Fotos von Wikimedia Commons oder gleichwertigen Quellen, nur mit freier Lizenz
  (CC0, CC BY, CC BY-SA). Die Lizenz wird aus den Metadaten gelesen, nicht geraten.
- **Lokal:** Die Bilder liegen in `img/`, je in 640 und 1280 px, und werden mit `srcset` eingebunden.
  Es gibt kein Hotlinking.
- **Nachweise:** Für jedes Bild stehen Urheber, Lizenz und Link auf der Seite und in `docs/recherche/bilder.md`.
- **Slideshow:**
  - wechselt automatisch alle 6 s
  - hat einen Pause-Knopf als erstes Bedienelement
  - bleibt bei „Reduced Motion“ angehalten
  - das erste Bild lädt sofort, die übrigen lazy
- Auf den Fotos sind keine erkennbaren Personen im Vordergrund.
- Insgesamt ist `img/` höchstens 5 MB groß.
- Der Selbsttest ist grün.

## Offene Fragen

–

## Umsetzung

Runner, 2026-12-19 (mit Helfer-Agent).

- Neu: `img/` (12 JPEGs, 6 Fotos je 640 und 1280 px, EXIF/GPS entfernt, zusammen 2,3 MB), `docs/recherche/bilder.md`
  (Herkunft, Lizenz, verworfene Fotos). Geändert: `index.html` — Slideshow als Band unter dem Kopftext (kein Text auf Fotos),
  Bildnachweis unter dem Foto und als Liste in der Fußzeile, Druck blendet die Slideshow aus.
- Fotos (Wikimedia Commons, Lizenz aus `extmetadata` gelesen): Falkenstein (Falk2, CC BY-SA 4.0), Lauchagrund Torstein (SchiDD,
  CC BY-SA 4.0), Aschenbergstein (SchiDD, CC BY-SA 4.0), Drachenschlucht (Jungsystems, CC BY-SA 4.0), Rennsteig am Inselsberg
  (Lukas Beck, CC BY 4.0), Wartburg (Robert Scarth, CC BY-SA 2.0). Keine Personen im Vordergrund (alle angesehen).
- Slideshow: Wechsel alle 6 s, Pause-Knopf erstes Bedienelement der Slideshow (Skip-Link aus 0009 bleibt erstes Element der Seite),
  bei „Reduced Motion“ angehalten, erstes Bild sofort (`fetchpriority="high"`), übrige lazy; `srcset` 640w/1280w, kein Hotlinking
  (grep: 0 Treffer `upload.wikimedia`).
- Selbsttest: `test -s index.html && python3 … HTMLParser` grün (vom Runner wiederholt), `node --check` auf 3 Skripte,
  Headless-Chrome 360/390/1280 px und Reduced Motion ohne JS-Fehler, kein horizontales Scrollen; Nachweis-Links HTTP 200.
- Nicht geprüft: echtes Handy, echtes Wischen, Screenreader.
- Folgepunkte (nicht entschieden, → Rohidee 0021): Torstein-Foto zeigt ein Schild „Klettern und Bouldern bei Strafe verboten“;
  kein freies Foto vom Sportklettern dort; Falkenstein als erstes Bild?; `img/` und `bilder.md` fehlen noch in AGENTS.md/README.
