# Klettergebiete — um Eisenach, Lauchagrund, Winterstein, Tambach-Dietharz

Recherche zu [Idee 0002](../ideas/0002-recherche-klettergebiete.md). Abrufdatum: **2026-12-19**.
Sperrungen und Niveau nachgezogen in [Idee 0011](../ideas/0011-sperrungen-nachpruefen.md) (2026-12-19) nach
[ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md): Spalte „Sperrung“, Abschnitte 5.1 und 5.2, Empfehlung in Abschnitt 6.
⚠️ = unsicher, alt oder nur aus einer Kurzangabe (Suchergebnis) übernommen. „k. A.“ = keine Angabe in der Quelle.

**Grundlage** ist der gedruckte Kletterführer „SteinReich Kletterführer Thüringen“ (Hocke/Krug, Geoquest-Verlag 2017/18,
Nordteil). Er wird hier **nur als Verweis** genannt. Topos, Routenlisten und Beschreibungen daraus sind nicht übernommen.
Alles unten stammt aus öffentlichen Quellen.

Wir planen nur **gebohrte Routen** (Sportklettern, Vorstieg, 4 Personen), im Fokus UIAA 5 bis 6, an starken Tagen 7 bis 8
([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md), ersetzt ADR 0005). Gerechnet wird ab **Eisenach (Markt)**, nicht ab der Base bei Eisenach.

## 0. Lage der Quellen (bitte zuerst lesen)

Öffentliche Daten zu den Thüringer Felsen sind dünn. Am 2026-12-19 waren diese Quellen erreichbar oder nicht:

| Quelle | Stand | Ergebnis |
|---|---|---|
| [DAV-Felsinfo: Thüringer Wald](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932) | Artikel 21.8.2023, geändert 7.12.2026 | gelesen; nur Überblick und Regeln, **keine Einträge zu einzelnen Felsen** |
| Landesverband Thüringen: Klettergebiete und Felssperrungen (`old.lvth.de/klettergebiete.html`, `old.lvth.de/felssperrungen.html`) | – | **nicht erreichbar** (Serverfehler 500; `www.lvth.de` mit falschem Zertifikat). Darauf verweist der DAV für aktuelle Sperrungen. |
| [thecrag.com: Thüringer Wald](https://www.thecrag.com/de/klettern/germany/thueringer-wald) | – | Seiten sperren automatischen Abruf (HTTP 403); nur Ausschnitte aus Suchergebnissen ⚠️ |
| [kvfl.com (Klettern in Thüringen)](https://kvfl.com/blog/) | Artikel von 2005 bis 2015 | gelesen; **alt** ⚠️ — Haken, Routen und Sperrungen können sich geändert haben |
| [thetopo.com (vormals 27crags): Hülloch](https://thetopo.com/crags/hulloch-germany) | – | gelesen |
| [Wikipedia: Falkenstein (Thuringia)](https://en.wikipedia.org/wiki/Falkenstein_(Thuringia)) | letzte Änderung 24.2.2025 | gelesen |
| [OpenStreetMap/Nominatim](https://nominatim.openstreetmap.org/) und [OSRM](https://router.project-osrm.org) | Abruf 19.12. | Koordinaten und Fahrzeiten |
| kvfl.com, Meldungen zu Sperrungen (Suche [„gesperrt“](https://kvfl.com/blog/?s=gesperrt), [„Falke“](https://kvfl.com/blog/?s=Falke)) | Beiträge 2007 bis 2013 | gelesen (Idee 0011); **alt** ⚠️ — einzige gefundene Angaben zu Sperrungen an einzelnen Felsen |
| [DAV: Klettern und Vogelschutz](https://www.alpenverein.de/artikel/klettern-und-vogelschutz_39bd665c-a579-4a14-bfc4-220d3ac9ca16) | 15.5.2017, geändert 9.3.2023 | gelesen (Idee 0011); Sperrzeiten für andere Regionen, **keine Angaben zu Thüringen** |
| Suche nach Arbeitskreis Klettern und Naturschutz (AKN) Thüringen, Naturschutzbehörden (Landkreis Gotha, Wartburgkreis), Naturschutzgebiet „Wälder mit Schluchten zwischen Wartburg und Hohe Sonne“, Presse zu Felssperrungen in Thüringen | 19.12. | **nichts Felsgenaues gefunden** (Idee 0011) |

**Folge:** Zahlen zu Graden, Zustieg und Ausrichtung fehlen oft („k. A.“). Für die Auswahl am Ende zählt der Kletterführer.
Diese Datei sagt, *wo* man dort nachschlägt und was öffentlich bekannt ist.

## 1. Namen geprüft

| Name in Idee 0002 | Geprüfter Name | Quelle | Anmerkung |
|---|---|---|---|
| Felsen um Eisenach | **Hangstein** (Nordwestlicher, Südöstlicher Hangstein) und **Bärenfalle** bei Mosbach | [kvfl.com](https://kvfl.com/blog/hangsteine-und-baerenfalle-bei-mosbach-eisenach/48/), [Nominatim](https://nominatim.openstreetmap.org/search?format=json&limit=3&q=Hangstein%2C%20Th%C3%BCringen) | kvfl schreibt „Hangsteine … bei Mosbach/Eisenach“. Die Gipfel liegen laut OpenStreetMap auf **Ruhlaer** Flur, Mosbach gehört zu Wutha-Farnroda. Zugang über die **Hohe Sonne** (Eisenach) oder Mosbach. |
| Felsen um Eisenach | weitere Felsen südlich der Wartburg (genannt: Obere Wehrmauer, Eisenacher Burg, Knappenkopf) ⚠️ | nur Suchergebnis-Ausschnitt von `climb.spider-net.de/thueringen/eisenach.phtml` (Seite nicht mehr erreichbar) | laut Ausschnitt Konglomerat, Bühlerhaken, im **Naturschutzgebiet**. Nicht weiter belegt; im Führer prüfen. |
| Lauchagrund | **Lauchagrund** bei Bad Tabarz (Sektoren u. a. Dreiherrenwand, Angstwand, Teufelsgrat, Aschenbergstein, Roter Turm) | [DAV](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932), [kvfl.com](https://kvfl.com/blog/das-herzstueck-des-inselberggebiet-der-lauchagrund/49/), [thecrag](https://www.thecrag.com/de/klettern/germany/lauchagrund) ⚠️ | Ort heißt heute **Bad Tabarz** (kvfl: „Tabarz“). |
| Winterstein | **Meisenstein** und **Treppenstein** bei Winterstein (Stadt Waltershausen) | [kvfl.com](https://kvfl.com/blog/felsen-bei-winterstein-meisenstein-treppenstein/50/), [Nominatim](https://nominatim.openstreetmap.org/search?format=json&limit=3&q=Treppenstein%2C%20Winterstein) | Winterstein ist Ortsteil von Waltershausen. Ein zweiter „Meisenstein“ (Aussichtspunkt bei Ruhla) ist laut OSM ein anderer Ort ⚠️. |
| Tambach-Dietharz | **Falkenstein** im Schmalwassergrund und **Felsen am Hülloch** | [Wikipedia](https://en.wikipedia.org/wiki/Falkenstein_(Thuringia)), [thecrag](https://www.thecrag.com/de/klettern/germany/tambach-dietharz) ⚠️, [thetopo](https://thetopo.com/crags/hulloch-germany) | thecrag: „die größten der historisch bedeutsame Falkenstein und die noch recht jungen Felsen am Hülloch“. |

## 2. Vergleichstabelle

**Art** (genau eine): `Klettergarten gebohrt` · `teils gebohrt` · `mobile Sicherung nötig` (sobald Keile, Friends oder Schlingen nötig
oder empfohlen sind). **UIAA-Bänder:** `bis 5` · `5+ bis 6` · `6+ bis 7` · `7+ und mehr`. kvfl nennt keine Skala; die Zahlen sehen
nach UIAA aus ⚠️. thetopo nutzt die französische Skala, umgerechnet nach üblicher Tabelle (ungefähr ⚠️).
**Fahrt** = Auto ab Eisenach (Markt, 50.97470, 10.31976), [OSRM](https://router.project-osrm.org), Abruf 19.12., ohne Verkehr.
**Sperrung** (genau ein Wert, [ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)): `frei` · `ganzjährig gesperrt` ·
`gesperrt von–bis (Grund)` · `unklar, vorher prüfen`. `frei` nur mit Quelle — am 2026-12-19 hat **kein** Fels eine solche Quelle.
Dahinter stehen Quelle und das Jahr, auf das sie sich bezieht. Brutsperren gelten nur für das Jahr ihrer Quelle; für 2027 siehe Abschnitt 5.2.

| Gebiet / Fels | Gestein | Höhe | Routen (ca.) | Grade (grob, UIAA) | Absicherung | Art | Verteilung bis 5 · 5+–6 · 6+–7 · 7+ | Zustieg | Ausrichtung / Sonne | Fahrt ab Eisenach | Sperrung | Quelle |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **Hangstein + Bärenfalle** (Hohe Sonne / Mosbach) | Konglomerat, „relativ fest“ | bis 60 m (drei Massive) | k. A. (Routenliste als Excel bei kvfl); Bärenfalle ca. 5, westl. Hangstein 2 | ca. 5 bis 8-; leichte Routen (5–6) vor allem am nordöstlichen Hangstein; Fünfer „nicht zahlreich“ | Bohrhaken und Ringe, teils alte Haken; „kleine Keile oder Friends“ trotzdem nützlich, eine Route „nicht ohne Keile“ | **mobile Sicherung nötig** (Gebiet: empfohlen), einzelne Routen gebohrt ⚠️ | k. A. · k. A. · k. A. · k. A. | k. A. ⚠️ (ab Hohe Sonne über den Rennsteig Richtung Inselsberg; Luftlinie ca. 1,5 km) | k. A. | Parkplatz Hohe Sonne: [6,1 km · 9 min](https://router.project-osrm.org/route/v1/driving/10.31976,50.97470;10.31883,50.93216?overview=false); Mosbach: [10,5 km · 16 min](https://router.project-osrm.org/route/v1/driving/10.31976,50.97470;10.3573894,50.9377922?overview=false) | `unklar, vorher prüfen` — Wanderfalke brütet am Hangstein, Horst wechselt ([kvfl.com, 2013](https://kvfl.com/blog/freigabe-nordoestlicher-hangstein/751/)) ⚠️ | [kvfl.com 2005](https://kvfl.com/blog/hangsteine-und-baerenfalle-bei-mosbach-eisenach/48/) ⚠️ |
| **Felsen südlich der Wartburg** (Obere Wehrmauer, Eisenacher Burg, Knappenkopf) ⚠️ | Konglomerat (Oberrotliegend) | k. A. | k. A. | k. A. | „ausreichend mit Bühlerhaken“ | **teils gebohrt** ⚠️ (Bühlerhaken; ob mobile Sicherung nötig ist, k. A.) | k. A. | k. A. | k. A. | nicht gemessen | `unklar, vorher prüfen` — laut Suchergebnis im Naturschutzgebiet, ob Klettern erlaubt ist, k. A. (Quelle ca. 10 Jahre alt) ⚠️ | Suchergebnis zu `climb.spider-net.de` (ca. 10 Jahre alt, Seite nicht erreichbar) ⚠️ |
| **Lauchagrund** (Bad Tabarz) | Porphyr; DAV: „brüchig und steil“, kvfl: „fast überall fest“ ⚠️ | Dreiherrenwand bis 26 m, Angstwand 16 m; einzelne Routen am Aschenbergstein 56–60 m | thecrag: Dreiherrenwand 103, Angstwand 41 ⚠️; viele weitere Sektoren | „alle Schwierigkeitsklassen“; Beispiele 5/6- bis 8- | nach Sanierung durch Tabarzer Kletterer „größtenteils gut“; Warnung vor alten, lockeren Einzelhaken | **teils gebohrt** ⚠️ | k. A. · k. A. · k. A. · k. A. | k. A. (thecrag: „Zustiegsinformation fehlt“) | k. A. | Parkplatz Massemühle: [32,3 km · 33 min](https://router.project-osrm.org/route/v1/driving/10.31976,50.97470;10.50588,50.85965?overview=false) | `unklar, vorher prüfen` — übrige Felsen; Vogelbrut-Sperren je Fels und Jahr ([kvfl.com, 2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/)) ⚠️ | [DAV](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932), [kvfl.com 2005](https://kvfl.com/blog/das-herzstueck-des-inselberggebiet-der-lauchagrund/49/) ⚠️, [thecrag](https://www.thecrag.com/de/klettern/germany/lauchagrund) ⚠️ |
| ↳ **Lauchagrund – Habichtskopf** | wie Lauchagrund | k. A. | k. A. | k. A. | k. A. | k. A. | k. A. | k. A. | k. A. | wie Lauchagrund | `gesperrt bis 31.7. (Brutzeit Falke)` — Beginn k. A.; „im Normalfall … jedes Jahr bis 31. Juli gesperrt“, 2007 ausnahmsweise frei ([kvfl.com, Stand 2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/)) ⚠️ | [kvfl.com 2005](https://kvfl.com/blog/das-herzstueck-des-inselberggebiet-der-lauchagrund/49/) (nur Name) |
| ↳ **Lauchagrund – Teufelsgrat** | wie Lauchagrund | k. A. | k. A. | Beispiel 7- (Sympathy for the Devil) | 4 Bohrlaschen an dieser Route | k. A. | k. A. | k. A. | k. A. | wie Lauchagrund | `unklar, vorher prüfen` — 2007 waren die Ausstiege von Alter Weg, Stimmungsweg und Namenloser Weg wegen Falkenbrut gesperrt, Zeitraum k. A. ([kvfl.com, Stand 2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/)) ⚠️ | [kvfl.com 2005](https://kvfl.com/blog/das-herzstueck-des-inselberggebiet-der-lauchagrund/49/) ⚠️ |
| **Meisenstein** (Winterstein) | „brüchig bis fest“ | „kurze Klettereien“ | 20 (Topo bei kvfl) | vor allem mittlere Grade; genannt 5 bis 8 | „von Route zu Route sehr unterschiedlich“ | **teils gebohrt** ⚠️ | nur 8 von 20 bekannt: 1 · 3 · 2 · 2 ⚠️ | kurz, ausgeschildert ⚠️ | k. A. | ca. Gasthaus Meisenstein: [22,4 km · 29 min](https://router.project-osrm.org/route/v1/driving/10.31976,50.97470;10.45378,50.88281?overview=false) ⚠️ | `unklar, vorher prüfen` — keine Angabe in öffentlichen Quellen | [kvfl.com 2005/2012](https://kvfl.com/blog/felsen-bei-winterstein-meisenstein-treppenstein/50/) ⚠️ |
| **Treppenstein** (Winterstein) | k. A. | k. A. | k. A. | k. A. | k. A. | k. A. ⚠️ | k. A. | k. A. | k. A. | wie Meisenstein (ca. 0,7 km weiter südlich) ⚠️ | `unklar, vorher prüfen` — keine Angabe in öffentlichen Quellen | [kvfl.com](https://kvfl.com/blog/felsen-bei-winterstein-meisenstein-treppenstein/50/) (nur Name), [OSM](https://nominatim.openstreetmap.org/search?format=json&limit=3&q=Treppenstein%2C%20Winterstein) |
| **Falkenstein** (Schmalwassergrund, Tambach-Dietharz) | Porphyr (Rhyolith, Andesit) | 96 m talseitig, ca. 25 m bergseitig | ca. 90 | k. A.; bis 8b+ (≈ UIAA 10+, „Direttissima“, 3 SL, frei 2013) | kvfl: Bohrhaken an den meisten Felsen der Gegend, „aktuellen Führer prüfen“ ⚠️ | **teils gebohrt** ⚠️ (Mehrseillängen, alte Erschließung seit 1852) | k. A. | Straße ab Tambach-Dietharz für Autos gesperrt; zu Fuß/Rad ca. 10 km laut Wikipedia ⚠️ | Westwand genannt, sonst k. A. | bis zum Ende der befahrbaren Straße nicht ermittelt ⚠️; Tambach-Dietharz: [45,7 km · 40 min](https://router.project-osrm.org/route/v1/driving/10.31976,50.97470;10.6168081,50.7944768?overview=false) | `unklar, vorher prüfen` — „zeitlich befristete Sperrung“ im Bereich der Brutplätze, Jahr k. A. ([thecrag](https://www.thecrag.com/de/klettern/germany/tambach-dietharz), Suchergebnis) ⚠️ | [Wikipedia](https://en.wikipedia.org/wiki/Falkenstein_(Thuringia)), [kvfl.com 2005](https://kvfl.com/blog/schmalwassergrund-kanzlersgrund-georgenthal-moosbachtal-asbachtal-felsen-bei-gehlberg-felsen-am-hermannsberg/52/) ⚠️, [kvfl.com 2013](https://kvfl.com/blog/freie-begehung-der-westwand-am-falkenstein/767/) |
| **Felsen am Hülloch** (Tambach-Dietharz) | k. A. | k. A. | 6 Sportrouten, 44 Boulder | 6a+ bis 7b (≈ UIAA 7- bis 9-) ⚠️ | k. A. (als „Sport“ geführt) | **Klettergarten gebohrt** ⚠️ (Art laut thetopo „Sport“, Haken k. A.) | 0 · 0 · 2 · 4 (umgerechnet) ⚠️ | k. A. | k. A. | Hülloch (Höhleneingang, Oberhofer Straße): [46,6 km · 43 min](https://router.project-osrm.org/route/v1/driving/10.31976,50.97470;10.6307956,50.7909443?overview=false) | `ganzjährig gesperrt` ⚠️ — Grundstückseigentümer verbietet per Schild Betreten und Klettern ([kvfl.com, 21.2.2011](https://kvfl.com/blog/huelloch-gesperrt/348/)); ob das 2027 noch gilt, unklar ([thetopo](https://thetopo.com/crags/hulloch-germany/access): „nicht immer erlaubt“) | [thetopo.com](https://thetopo.com/crags/hulloch-germany/routelist) |

## 3. Gebiete im Einzelnen

### 3.1 Hangstein und Bärenfalle (um Eisenach, Hohe Sonne / Mosbach)

**Charakter:** Drei Massive bis 60 m aus „relativ festem“ Konglomerat, erschlossen seit den 1930er-Jahren von Eisenacher und
Waltershäuser Bergsteigern ([kvfl.com, 2005](https://kvfl.com/blog/hangsteine-und-baerenfalle-bei-mosbach-eisenach/48/) ⚠️).
Am nächsten an Eisenach: 9 min bis zum Parkplatz Hohe Sonne.
**Vorstieg:** Absicherung laut Quelle meist gut mit Bohrhaken und Ringen, aber „kleine Keile oder Friends“ werden empfohlen.
Für uns heißt das: nur Routen, die im Führer durchgehend gebohrt sind. Die Fünfer sind „nicht zahlreich“, leichtere Routen (5–6)
gibt es vor allem am nordöstlichen Hangstein.
**Gebohrte Routen aus öffentlicher Quelle** (kvfl.com 2005, Längen k. A., Stand vor 20 Jahren ⚠️):
Quark-Sahne-Team 6 (16 BH) · Leisetreter 7- (7 BH, 1 R) · Elchtest 7 (12 BH, 2 R) · The Wall II 7 (7 BH) · Balu 6+ (Bärenfalle, Haken k. A.).
**Koordinaten (WGS84):** Parkplatz Hohe Sonne 50.93216, 10.31883 · Mosbach (Ortsmitte) 50.93779, 10.35739 · Fels: Nordwestlicher
Hangstein 50.92098, 10.33731, Südöstlicher Hangstein 50.92026, 10.33653 ([Nominatim](https://nominatim.openstreetmap.org/search?format=json&limit=3&q=Hangstein%2C%20Th%C3%BCringen)).
**Regeln und Sperrungen:**
- Zeitliche Sperrung: Am Hangstein brütet der **Wanderfalke**. 2013 wurde der nordöstliche Hangstein freigegeben, weil der Horst
  umgezogen war ([kvfl.com, 30.4.2013](https://kvfl.com/blog/freigabe-nordoestlicher-hangstein/751/), nur Kurztext gesehen ⚠️).
  Daraus folgt: hier gibt es Brutsperren, Zeitraum für 2027 **unklar, vorher prüfen** (typisch Februar bis Juni, siehe Abschnitt 4).
- Zone, Magnesia, Toprope, Umlenker: k. A. in öffentlichen Quellen.
- Parken: Parkplatz Hohe Sonne oder Ortsende Mosbach (Schild „Wachstein“) (kvfl.com).

### 3.2 Felsen südlich der Wartburg ⚠️

Ein Suchergebnis nennt „Obere Wehrmauer, Eisenacher Burg, Knappenkopf“: ein breites Felsmassiv südlich der Wartburg, Konglomerat,
„ausreichend mit Bühlerhaken bestückt“, im **Naturschutzgebiet**. Die Quellseite (`climb.spider-net.de`) ist nicht mehr erreichbar.
Ob dort Klettern erlaubt ist, ist **unklar**. Nicht empfehlen, bevor der Führer und die Sperrliste es bestätigen.
Koordinaten, Routen und Sperrungen: k. A.

### 3.3 Lauchagrund (Bad Tabarz)

**Charakter:** Rote Porphyrfelsen, laut DAV eines der „bedeutendsten Sportklettergebiete“ im Thüringer Wald
([DAV](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932)). Viele Sektoren, größter
laut thecrag die Dreiherrenwand (103 Routen, bis 26 m) ⚠️. Die Quellen widersprechen sich beim Fels: DAV „brüchig und steil“,
kvfl „fast überall fest“ ⚠️.
**Vorstieg:** Nach Sanierung durch Tabarzer Kletterer „größtenteils gut“ gesichert; alte Einzelhaken sind teils locker und kein
sicherer Stand ([kvfl.com, 2005](https://kvfl.com/blog/das-herzstueck-des-inselberggebiet-der-lauchagrund/49/) ⚠️). Alle Grade
vertreten — das größte Angebot für unsere Gruppe.
**Gebohrte Routen aus öffentlicher Quelle** (kvfl.com 2005 ⚠️):
Links der Roten 5/6- (Aschenbergstein, 56 m, Haken k. A.) · Hexenjagd 6 (Aschenbergstein, 60 m, Haken k. A.) ·
Sympathy for the Devil 7- (Teufelsgrat, 4 Bohrlaschen, auch für Toprope) · Sensia 100 7- (Aschenbergstein) · Kopfschuss 8- (Aschenbergstein).
**Koordinaten:** Parkplatz an der Massemühle (Lauchagrundstraße) 50.85977, 10.50591
([Nominatim](https://nominatim.openstreetmap.org/search?format=json&limit=3&q=Massem%C3%BChle,+Tabarz)) · Fels: k. A. ⚠️ (im Grund oberhalb der Massemühle, im Führer nachschlagen).
**Regeln und Sperrungen:**
- Zeitliche Sperrung (Idee 0011): Laut kvfl.com ist der **Habichtskopf** „im Normalfall … jedes Jahr bis 31. Juli gesperrt“
  (Falkenbrut). 2007 war er ausnahmsweise frei, dafür waren am **Teufelsgrat** die Ausstiege von Alter Weg, Stimmungsweg und
  Namenloser Weg gesperrt ([kvfl.com, 11.4.2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/) ⚠️ — Stand 2007).
  Habichtskopf: **gesperrt bis 31.7.**, Beginn k. A. Teufelsgrat und alle übrigen Felsen: **unklar, vorher prüfen**.
- Zone: k. A.; im Thüringer Wald gilt meist das Dreizonenkonzept (Abschnitt 4).
- Magnesia, Toprope, Umlenker: k. A.; „Sympathy for the Devil“ wird als toprope-geeignet genannt.
- Parken: an der Massemühle (Richtung Inselsberg) (kvfl.com).

### 3.4 Meisenstein und Treppenstein (Winterstein)

**Charakter:** Kurze Klettereien an „brüchigem bis festem“ Fels, vor allem mittlere Grade, 20 Routen im Topo von kvfl
([kvfl.com, 2005, geändert 2012](https://kvfl.com/blog/felsen-bei-winterstein-meisenstein-treppenstein/50/) ⚠️).
Zum Treppenstein gibt es keine öffentlichen Angaben außer dem Namen.
**Vorstieg:** Absicherung „von Route zu Route sehr unterschiedlich“ — nur gebohrte Routen laut Führer nehmen.
**Routen aus öffentlicher Quelle** (Haken jeweils k. A. ⚠️): Buchenkante 5 · Vatergefühle 5+ · Meisenweg 6- · Rühler Verschneidung 7- · Meisenmann 8.
**Koordinaten:** Parkplatz laut kvfl „an der höchsten Stelle“ der B88 zwischen Schmerbach und Seebach, Koordinaten k. A. ⚠️ ·
Gasthaus Meisenstein (Winterstein) 50.88281, 10.45378 ⚠️ · Treppenstein (Fels) 50.87618, 10.45689
([Nominatim](https://nominatim.openstreetmap.org/search?format=json&limit=3&q=Treppenstein%2C%20Winterstein)) · Meisenstein (Fels): k. A. ⚠️.
**Regeln und Sperrungen:** Sperrung k. A. → **unklar, vorher prüfen**. Zone, Magnesia, Toprope, Umlenker: k. A.
Parken: B88 oder ab Touristinfo Winterstein, ausgeschildert (kvfl.com).

### 3.5 Falkenstein (Schmalwassergrund, Tambach-Dietharz)

**Charakter:** Der bekannteste Fels des Thüringer Waldes, 96 m hoch auf der Talseite, Porphyr, erste Besteigung 1852
([Wikipedia](https://en.wikipedia.org/wiki/Falkenstein_(Thuringia))). Rund 90 Routen ([kvfl.com, 2005](https://kvfl.com/blog/schmalwassergrund-kanzlersgrund-georgenthal-moosbachtal-asbachtal-felsen-bei-gehlberg-felsen-am-hermannsberg/52/) ⚠️),
darunter schwere Mehrseillängen (Direttissima 8b+, [kvfl.com, 2013](https://kvfl.com/blog/freie-begehung-der-westwand-am-falkenstein/767/)).
**Vorstieg:** Mehrseillängen an altem Klettergebiet; wie durchgehend gebohrt die Routen sind, ist öffentlich nicht belegt ⚠️.
Der Zugang ist weit: Die Straße ab Tambach-Dietharz an der Schmalwasser-Talsperre vorbei ist für Autos gesperrt, laut Wikipedia
ca. 10 km zu Fuß oder mit dem Rad. Am Fuß steht eine Bergwachthütte.
**Gebohrte Routen aus öffentlicher Quelle:** keine mit Grad und Haken gefunden.
**Koordinaten:** Fels 50.74611, 10.64306 ([Wikipedia](https://en.wikipedia.org/wiki/Falkenstein_(Thuringia))) · Parkplatz k. A. ⚠️
(Tambach-Dietharz Ortsmitte 50.79448, 10.61681).
**Regeln und Sperrungen:** thecrag erwähnt laut Suchergebnis eine „zeitlich befristete Sperrung“ im Bereich der Brutplätze
([thecrag](https://www.thecrag.com/de/klettern/germany/tambach-dietharz) ⚠️) → **unklar, vorher prüfen**. Zone, Magnesia, Toprope, Umlenker: k. A.
Parken: k. A.

### 3.6 Felsen am Hülloch (Tambach-Dietharz)

**Charakter:** Junges Gebiet, vor allem Bouldern (44 Boulder bis 8B), dazu 6 Sportrouten
([thetopo.com](https://thetopo.com/crags/hulloch-germany)).
**Vorstieg:** Die Sportrouten liegen bei 6a+ bis 7b (≈ UIAA 7- bis 9- ⚠️) — höchstens etwas für starke Tage.
**Sportrouten aus öffentlicher Quelle** (Längen k. A.): Tor zur Hölle 6a+ · machs nä mi 6b · Danielroute 6c · Orang Utan Klaus 6c · Bratwurst Äquator 6c+.
**Koordinaten:** Hülloch (Höhleneingang an der Oberhofer Straße) 50.79094, 10.63080
([Nominatim](https://nominatim.openstreetmap.org/search?format=json&limit=3&q=H%C3%BClloch%2C%20Tambach-Dietharz)) — ob das der Fels ist, ⚠️. Parkplatz k. A.
**Regeln und Sperrungen:** thetopo: „Access info missing“, Klettern „nicht immer erlaubt“; Platz für Anwohner und Landmaschinen
lassen, Feuer nur mit Genehmigung ([thetopo.com](https://thetopo.com/crags/hulloch-germany/access)).
2011 hat der Grundstückseigentümer per Schild verboten, das Gelände zu betreten oder zu beklettern (Grund laut Artikel: Versicherung)
([kvfl.com, 21.2.2011](https://kvfl.com/blog/huelloch-gesperrt/348/) ⚠️). Eine Aufhebung wurde nicht gefunden.
Sperrung → **ganzjährig gesperrt** ⚠️ (Stand 2011, bis eine neuere Quelle das Gegenteil zeigt; Idee 0011).

## 4. Allgemeine Kletterregeln in Thüringen

Quelle: [DAV-Felsinfo Thüringer Wald](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932) (geändert 7.12.2026).

- Rund 120 Kletterfelsen in Thüringen; Thüringer Wald vulkanisch (Porphyr).
- **Dreizonenkonzept** des DAV in den meisten Gebieten:
  - Zone 1 (Ruhezone): kein Seilklettern; Bouldern erlaubt, wenn nicht anders vermerkt.
  - Zone 2 (Naturschutz hat Vorrang): nur bestehende Routen, **nur bis zum Umlenker**, keine Neutouren.
  - Zone 3: Klettern und Neutouren erlaubt.
- Neutouren nur nach Absprache mit der IG Klettern bzw. den Felspaten.
- Wegen Vogelbrut sind einige Felsen **zeitweise**, andere **ganzjährig** gesperrt. Welche, sagt die Seite nicht.
- Im Schlosspark Altenstein bei Bad Liebenstein ist Klettern verboten (Denkmalschutz).
- Allgemein für Brutsperren nennt der DAV ungefähr: **Wanderfalke 15. Februar bis 30. Juni, Uhu ab 15. Januar**, je nach Brutverlauf bis Juni/Juli;
  ist die Brut beendet oder der Fels unbewohnt, wird früher freigegeben
  ([DAV: Klettern und Vogelschutz](https://www.alpenverein.de/artikel/klettern-und-vogelschutz_39bd665c-a579-4a14-bfc4-220d3ac9ca16) ⚠️ — Zeiträume aus dem Suchergebnis, nicht thüringenspezifisch).
  **Nachgeprüft (Idee 0011):** Der Artikel (geändert 9.3.2023) nennt nur Zeiträume anderer Regionen, z. B. Elbsandsteingebirge
  Wanderfalke 15.2.–30.6., Uhu 15.1.–15.8.; nördlicher Frankenjura Wanderfalke 1.2.–30.6., Uhu 1.1.–31.7. Allgemein: „von Januar/Februar
  bis Juni/Juli“, laufend an den Brutverlauf angepasst. Für Thüringen gibt es dort keine Zeiträume. Der einzige Thüringer Wert ist
  „bis 31. Juli“ am Habichtskopf ([kvfl.com, 2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/) ⚠️).
- **Ringabstände, Regeln zu Schlingen, Magnesia und Toprope** in Thüringen: in den erreichbaren öffentlichen Quellen **nicht gefunden** ⚠️.
  Im Kletterführer (Einleitung, Abschnitt zu Regeln und Absicherung) nachschlagen.

## 5. Sperrungen: nicht bekletterbar, vor der Fahrt prüfen

Brutsperren werden **jedes Jahr neu** gesetzt und während der Saison angepasst
([DAV: Klettern und Vogelschutz](https://www.alpenverein.de/artikel/klettern-und-vogelschutz_39bd665c-a579-4a14-bfc4-220d3ac9ca16)).
Alles in dieser Datei ist ein Stand aus alten Quellen oder „unklar“. Die aktuelle Thüringer Sperrliste war am 2026-12-19 nicht erreichbar.

### 5.1 Nicht bekletterbar

Laut DAV sind in Thüringen „einige Felsen sowohl temporär als auch ganzjährig gesperrt“; welche, steht nur in der Liste des
Landesverbands, die nicht erreichbar war ([DAV-Felsinfo Thüringer Wald](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932), Stand 7.12.2026).
Was öffentlich belegt ist:

| Fels | Status | Grund | Quelle (Jahr) |
|---|---|---|---|
| Felsen am Hülloch (Tambach-Dietharz) | **ganzjährig gesperrt** ⚠️ | Grundstückseigentümer verbietet Betreten und Klettern (Schild) | [kvfl.com](https://kvfl.com/blog/huelloch-gesperrt/348/) (2011); [thetopo](https://thetopo.com/crags/hulloch-germany/access): „nicht immer erlaubt“ (Jahr k. A.). Ob das Verbot 2027 noch gilt, unklar. |
| Felsen im Altensteiner Schlosspark (Bad Liebenstein) | **Klettern verboten** | Denkmalschutz | [DAV](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932) (2026). Kein Zielgebiet dieser Recherche, nur zur Vollständigkeit. |
| Felsen südlich der Wartburg (Obere Wehrmauer, Eisenacher Burg, Knappenkopf) | **unklar, ob erlaubt** ⚠️ | laut Suchergebnis im Naturschutzgebiet | Suchergebnis zu `climb.spider-net.de` (ca. 10 Jahre alt, Seite nicht erreichbar). Eine Schutzgebietsverordnung mit Kletterregel wurde nicht gefunden. |
| Felsen in **Zone 1** (Ruhezone) | kein Seilklettern | Dreizonenkonzept | [DAV](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932) (2026). Welche unserer Felsen Zone 1 sind: k. A. ⚠️ |

**Beschreibt der Kletterführer diese Felsen trotzdem?** Öffentlich nicht prüfbar. Laut Abschnitt 7 führt der Nordteil das Gebiet
Tambach-Dietharz mit dem Hülloch ⚠️. Bitte im gedruckten Führer nachsehen, ob dort Hülloch und die Felsen an der Wartburg stehen
und welche Felsen als gesperrt oder Zone 1 markiert sind. Seitenzahlen bitte hier ergänzen: Hülloch S. ?, Wartburg S. ?.
Inhalte aus dem Führer werden nicht übernommen.

### 5.2 Vor der Fahrt prüfen

Wo die aktuellen Sperren stehen:

| Stelle | Link | Hinweis |
|---|---|---|
| DAV-Landesverband Thüringen, Felssperrungen | [old.lvth.de/felssperrungen.html](https://old.lvth.de/felssperrungen.html) | Darauf verweist der DAV für „aktuelle Sperrungen“. Am 19.12.2026 Serverfehler 500 ⚠️. Ggf. neue Adresse unter [lvth.de](https://www.lvth.de) (Zertifikat am 19.12. fehlerhaft ⚠️). |
| DAV-Felsinfo Thüringer Wald | [alpenverein.de](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932) | Regeln und Links; keine Einträge pro Fels (Stand 7.12.2026). Übersicht: [DAV-Felsinfo](https://www.alpenverein.de/thema/felsinfo), Seite 2. |
| Arbeitskreis Klettern und Naturschutz (AKN) / IG Klettern Thüringen | – | Keine öffentliche Seite gefunden ⚠️. Der DAV nennt IG Klettern und Felsbetreuer als Ansprechpartner für Neutouren ([DAV](https://www.alpenverein.de/artikel/thueringer-wald_91349089-a3db-484a-82e6-e5733cd3b932)). |
| Untere Naturschutzbehörde Landkreis Gotha (Lauchagrund, Winterstein, Tambach-Dietharz) | [landkreis-gotha.de](https://www.landkreis-gotha.de) | Keine Sperrliste online gefunden; zuständige Behörde zum Nachfragen ⚠️ (Zuordnung der Orte zum Landkreis: nicht eigens belegt). |
| Untere Naturschutzbehörde Wartburgkreis (Hangstein/Ruhla, Eisenach) | [wartburgkreis.de](https://www.wartburgkreis.de) | wie oben ⚠️ |
| kvfl.com, Meldungen | [kvfl.com/blog](https://kvfl.com/blog/?s=gesperrt) | Hat 2007–2013 Sperrungen und Freigaben gemeldet; ob noch gepflegt, unklar ⚠️. |
| thecrag.com, Gebietsseiten | [Tambach-Dietharz](https://www.thecrag.com/de/klettern/germany/tambach-dietharz), [Lauchagrund](https://www.thecrag.com/de/klettern/germany/lauchagrund) | Laut Suchergebnis Hinweise auf Brutsperren; Abruf für uns gesperrt (HTTP 403) ⚠️. |
| Schilder am Zustieg und am Fels | – | Laut thecrag (Suchergebnis) sind gesperrte und freie Bereiche mit den bundesweit üblichen Kreuz- und Pfeil-Symbolen markiert ⚠️. Im Zweifel nicht klettern. |

**Ab wann sind die Sperren für 2027 bekannt?** Keine Quelle nennt einen Termin. Was die Quellen hergeben:
- Sperrzeiten beginnen je nach Art und Region im **Januar/Februar** und enden im **Juni/Juli**, in einzelnen Regionen beim Uhu
  erst am 15. August ([DAV](https://www.alpenverein.de/artikel/klettern-und-vogelschutz_39bd665c-a579-4a14-bfc4-220d3ac9ca16), nicht thüringenspezifisch ⚠️).
- In Thüringen wurden Sperrungen und Freigaben einzelner Felsen in den gefundenen Jahren **im April** gemeldet, sobald klar war, wo
  die Falken brüten ([11.4.2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/),
  [17.4.2009](https://kvfl.com/blog/befristete-felssperrung-an-den-aposteln/218/), [30.4.2013](https://kvfl.com/blog/freigabe-nordoestlicher-hangstein/751/)) ⚠️.
- Daraus folgt **[Vorschlag]**: Die Sperren für 2027 sind voraussichtlich **ab Mitte/Ende April 2027** bekannt. Bei einem Termin
  im Mai/Juni Ende April prüfen und eine Woche vor der Fahrt noch einmal. Bei einem Termin in der zweiten Jahreshälfte kurz vor der
  Fahrt prüfen (ganzjährige Sperrungen und späte Freigaben).

**Je Termin-Option** (ADR 0005/0007):
- **Mai/Juni 2027:** mitten in der Brutzeit. Habichtskopf gesperrt (bis 31.7., Stand 2007 ⚠️); Hangstein, Teufelsgrat, Falkenstein
  mit bekannten Brutplätzen **unklar, vorher prüfen**.
- **Zweite Jahreshälfte 2027:** Juli ist noch Sperrzeit (Habichtskopf bis 31.7.; Uhu andernorts bis 15.8. ⚠️). Ab etwa **Mitte August**
  sind nach allen gefundenen Zeiträumen keine Brutsperren mehr zu erwarten ⚠️; ganzjährige Sperrungen (Hülloch) bleiben.

## 6. [Vorschlag] Welches Gebiet für welchen Tag

Nichts davon ist entschieden. Jede Empfehlung gilt nur, wenn der Fels zum Termin **nicht gesperrt** ist (ADR 0007) und die
Routen im Führer als gebohrt stehen. Ausgerichtet auf **UIAA 5–6, an starken Tagen 7–8**
([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)); Routenbeispiele aus Abschnitt 3, alle aus alten Quellen ⚠️.
Kein Fels hat für 2027 den Status `frei` — jede Empfehlung setzt die Prüfung aus Abschnitt 5.2 voraus.

- **Haupttag(e): Lauchagrund.** Größtes Angebot, alle Grade, saniert, 33 min ab Eisenach. Gut für zwei Seilschaften mit 5–6 und
  einzelnen 7–8. Beispiele 5–6: Links der Roten 5/6-, Hexenjagd 6 · 7–8: Sympathy for the Devil 7-, Sensia 100 7-, Kopfschuss 8-.
  **Habichtskopf nicht vor dem 1.8.** (Brutsperre bis 31.7., Stand 2007 ⚠️); im Mai/Juni auch den **Teufelsgrat** (Sympathy for the
  Devil) erst nach Prüfung der aktuellen Sperren.
- **Anreisetag (nachmittags) oder Abreisetag: Hangstein / Bärenfalle.** 9 min ab Eisenach zur Hohen Sonne. Wanderfalke brütet hier:
  im **Mai/Juni nur, wenn die aktuelle Sperrliste den Fels freigibt**; in der zweiten Jahreshälfte nach Prüfung. Viele Routen brauchen laut Quelle
  zusätzlich Keile — nur die gebohrten nehmen. Beispiele 5–6: Quark-Sahne-Team 6 (16 BH), leichtere Routen am nordöstlichen
  Hangstein · 7–8: Leisetreter 7-, Elchtest 7, The Wall II 7.
- **Halber Tag oder Abreisetag Richtung Westen: Meisenstein (Winterstein).** Kurze Routen, mittlere Grade, 29 min, kurzer Zustieg.
  Beispiele 5–6: Buchenkante 5, Vatergefühle 5+, Meisenweg 6- · 7–8: Rühler Verschneidung 7-, Meisenmann 8 (Haken jeweils k. A. ⚠️).
  Sperrung unklar → vorher prüfen.
- **Falkenstein:** nur, wenn der Führer gebohrte Mehrseillängen im Bereich 5–6 (oder 7–8 an einem starken Tag) zeigt und die
  aktuelle Liste keine Brutsperre nennt (Brutplätze laut thecrag ⚠️); Zugang ca. 10 km ohne Auto.
- **Nicht empfohlen: Hülloch.** Ganzjährig gesperrt (Eigentümer, Stand 2011 ⚠️); außerdem liegen die 6 Sportrouten bei UIAA ≈ 7- bis 9-,
  über unserem Schwerpunkt. Nur wieder aufnehmen, wenn eine neuere Quelle Klettern dort erlaubt.
- **Nicht empfohlen: Felsen südlich der Wartburg**, solange unklar ist, ob Klettern im Naturschutzgebiet erlaubt ist.
- **Regenausweichziel:** In den Quellen keines belegt ⚠️. (Die Hülloch-Grotte fällt wegen der Sperrung weg.)

## 7. Verweis auf den Kletterführer

„SteinReich Kletterführer Thüringen“ (Hocke/Krug, Geoquest, 2017/18), Nordteil 1: Gebiete Eisenach (Hangstein), Lauchagrund,
Winterstein, Tambach-Dietharz (Falkenstein, Hülloch). Seitenzahlen: bitte aus dem gedruckten Führer ergänzen (öffentlich nicht verfügbar).
Aus dem Führer wird hier nichts übernommen.
