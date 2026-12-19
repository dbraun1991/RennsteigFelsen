# Bilder — frei lizenziert, mit Nachweis

Datenbasis für die Kopfbild-Slideshow ([Idee 0010](../ideas/0010-kopfbild-freie-fotos.md), nach dem Vorbild Ges-use, dort
Ideen 0029, 0034, 0043 und ADR 0008). Alle Fotos stammen von **Wikimedia Commons**. Lizenz, Urheber und Beschreibung wurden am
**2026-12-19** aus den Metadaten der Dateiseite gelesen (Commons-API `imageinfo` mit `extmetadata`, Felder `LicenseShortName`,
`LicenseUrl`, `Artist`, `ImageDescription`), nicht geraten. Zugelassen sind nur CC0, CC BY und CC BY-SA — keine NC-, ND- oder
unklaren Lizenzen, keine Free Art License (FAL), keine Bilder von Tourismus-Seiten.

## Wie die Dateien entstanden sind

- Original von `upload.wikimedia.org` geladen (die Datei, die die API als `url` nennt), am 2026-12-19.
- Mit Pillow auf **1280 px** und **640 px** Breite verkleinert (Lanczos), als JPEG gespeichert (Qualität 80 bzw. 78, progressiv).
  Dabei wurden alle Metadaten (EXIF, GPS, Farbprofil) entfernt. Der Bildinhalt ist sonst nicht verändert, nicht beschnitten.
- Ablage: `img/NAME-1280.jpg` und `img/NAME-640.jpg`, eingebunden mit `srcset` (640w, 1280w). Kein Hotlinking.
- Der Ausschnitt im Kopf entsteht nur in der Anzeige (CSS `object-fit: cover`, bei einigen Fotos mit `object-position`).
- Größe von `img/` zusammen: rund 2,3 MB (Grenze laut Idee: 5 MB).

Auf keinem der Fotos sind Personen im Vordergrund zu sehen (beim Auswählen in 1280 px geprüft).

## Kopfbild-Slideshow (Reihenfolge wie auf der Page)

| # | Motiv | Urheber | Lizenz | Dateiseite | Original | lokal |
|---|---|---|---|---|---|---|
| 1 | Falkenstein bei Tambach-Dietharz, von der Lipswiese; davor der Stützpunkt der Bergwacht | Falk2 | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.de) | [Datei](https://commons.wikimedia.org/wiki/File:J29_921_Falkenstein.jpg) | 5850 × 3900, 2017 | `img/falkenstein-640.jpg`, `-1280.jpg` |
| 2 | Torstein über dem Lauchagrund bei Tabarz (Felsbogen aus Porphyr; am Fels das Schild „Klettern und Bouldern bei Strafe verboten“) | SchiDD | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.de) | [Datei](https://commons.wikimedia.org/wiki/File:Tabarz-Lauchagrund-Torstein-2.jpg) | 3488 × 2616, 2016 | `img/lauchagrund-torstein-640.jpg`, `-1280.jpg` |
| 3 | Aschenbergstein über dem Lauchagrund bei Tabarz (Gipfelkreuz) | SchiDD | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.de) | [Datei](https://commons.wikimedia.org/wiki/File:Tabarz-Lauchagrund-Aschenbergstein-1.jpg) | 2457 × 1638, 2016 | `img/aschenbergstein-640.jpg`, `-1280.jpg` |
| 4 | Drachenschlucht bei Eisenach (NSG „Wartburg–Hohe Sonne“) | Jungsystems | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.de) | [Datei](https://commons.wikimedia.org/wiki/File:Naturpark_Th%C3%BCringer_Wald_Drachenschlucht_Eisenach.jpg) | 2700 × 1801, 2005 | `img/drachenschlucht-640.jpg`, `-1280.jpg` |
| 5 | Rennsteig im NSG „Großer Inselsberg“ | Lukas Beck | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.de) | [Datei](https://commons.wikimedia.org/wiki/File:Naturschutzgebiet_Gro%C3%9Fer_Inselsberg_lub_2025-04-14_img17_Rennsteig.jpg) | 4032 × 3024, 2025 | `img/rennsteig-inselsberg-640.jpg`, `-1280.jpg` |
| 6 | Wartburg über Eisenach | Robert Scarth | [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/deed.de) | [Datei](https://commons.wikimedia.org/wiki/File:Wartburg_Eisenach_DSCN3512.jpg) | 2399 × 1881, 2006 | `img/wartburg-640.jpg`, `-1280.jpg` |

Die Nachweise stehen auf der Page unter dem Kopfbild (zum jeweils sichtbaren Foto) und vollständig im Fuß unter „Quellen“.

## Geprüft, aber nicht genommen

- **Free Art License, nicht zugelassen:** die Fotos von A.Savin zu Falkenstein („Thuringia Tambach-Dietharz asv2020-07 img25–28
  Falkenstein“), Großem Inselsberg („Thuringia asv2020-07 Grosser Inselsberg img2–4“) und Wartburg („Thuringia Eisenach asv2020-07
  img23 Wartburg Castle“).
- **Weitere Falkenstein-Fotos** (frei, aber zweites Bild desselben Felsens): „J29 920 Falkenstein.jpg“, „J29 923 Falkenstein.jpg“
  (Falk2, CC BY-SA 4.0), „Falkenstein rock germany May 2023.jpg“ und „Falkenstein in Thuringia May 2020.jpg“ (Thuringius, CC0;
  letzteres eine Luftaufnahme).
- **Großer Inselsberg als Berg:** „Großer Inselsberg nördlich des Dolmar 02.jpg“ (Wikitarisch, CC BY 4.0) — sehr dunstig, der Berg
  ist im Kopf-Ausschnitt kaum zu erkennen. „View of Großer Inselsberg 03.jpg“ (John Samuel, CC BY-SA 4.0) zeigt nur das Berggasthaus.
- **Wartburg, andere Ansichten:** „Outside view of Wartburg Castle (4).jpg“ (Krzysztof Golik, CC BY-SA 4.0, Torhaus von innen),
  „Wartburg, ON.jpg“ (JFVoll, CC BY-SA 4.0 — zeigt ein Ortsschild „Wartburg“ an einer Landstraße, nicht die Burg).
- **Klettern am Fels:** kein passendes freies Foto aus den Gebieten der Page gefunden ⚠️. Die Commons-Volltextsuche war während
  der Recherche zeitweise überlastet („Search is currently too busy“); Suchen nach „Falkenstein Thüringer Wald“ und „Rennsteig
  Wanderweg“ liefen deshalb nur teilweise ⚠️.
