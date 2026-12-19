# 0010: Kopfbild mit freien Fotos (CC), lokal im Repo

Status: Agent Ready · Value: 5 · Stand: 2026-12-19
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

(trägt der Runner ein)
