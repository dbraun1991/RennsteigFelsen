# Termin-Optionen 2027 — lange Wochenenden Mai/Juni und 2. Jahreshälfte

Recherche zu [Idee 0005](../ideas/0005-recherche-termin-optionen.md). Abrufdatum: **2026-12-19**.
⚠️ = unsicher, alt, eigene Rechnung oder nur aus einem Suchergebnis. **Entschieden wird hier nichts** — das macht die Gruppe.

Rahmen: 4 Personen, Start Duisburg (NRW), Base bei Eisenach (Thüringen), gebohrte Routen, Fokus UIAA 5–6, an starken Tagen 7–8
([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md), ersetzt ADR 0005). **Sperrungen sind verbindlich** (ADR 0007).
Die Felsen und ihr Sperr-Stand kommen aus der Recherche zu Idee 0002: [klettergebiete.md](klettergebiete.md).

## 1. Feiertage 2027 (NRW und Thüringen)

Quellen:
- Liste mit Wochentagen und Bundesländern: [schulferien.org, Feiertage 2027](https://www.schulferien.org/deutschland/feiertage/2027/)
- NRW, Gesetzestext: [§ 2 Feiertagsgesetz NRW (lexmea)](https://lexmea.de/gesetz/feiertg-nrw/2), amtlich: [recht.nrw.de](https://recht.nrw.de/lrgv/gesetz/01012000-bekanntmachung-der-neufassung-des-gesetzes-ueber-die-sonn-und-feiertage/)
- Thüringen, Gesetzestext: [§ 2 Thüringer Feier- und Gedenktagsgesetz](https://www.kirchenrecht-ekm.de/pdf/9627.pdf) (Fassung mit Änderung vom 26.3.2019, Weltkindertag).
  Ein Gesetzentwurf für den 8. Mai als Feiertag wurde am 6.3.2025 abgelehnt ([Plenarprotokoll 8/10](https://parldok.thueringer-landtag.de/ParlDok/dokument/100774/10_plenarsitzung.pdf)) ⚠️ (nur Suchergebnis gesehen).

Wochentage selbst nachgerechnet (Python `datetime`), stimmen mit schulferien.org überein.

| Datum | Tag | Feiertag | NRW | Thüringen | Anmerkung |
|---|---|---|---|---|---|
| 1.5.2027 | Sa | Tag der Arbeit | ja | ja | fällt auf Samstag → kein langes Wochenende |
| 6.5.2027 | Do | Christi Himmelfahrt | ja | ja | Fr 7.5. = **Brückentag** |
| 16.5.2027 | So | Pfingstsonntag | (Sonntag) | (Sonntag) | |
| 17.5.2027 | Mo | Pfingstmontag | ja | ja | |
| 27.5.2027 | Do | Fronleichnam | ja | **nur einzelne katholische Gemeinden** (v. a. Eichsfeld) ⚠️ | **nur NRW** — Fr 28.5. = **Brückentag** |
| 20.9.2027 | Mo | Weltkindertag | **nein** | ja | **nur Thüringen** |
| 3.10.2027 | So | Tag der Deutschen Einheit | ja | ja | fällt auf Sonntag → kein Zusatztag |
| 31.10.2027 | So | Reformationstag | nein | ja | **nur Thüringen**, fällt auf Sonntag → kein Zusatztag |
| 1.11.2027 | Mo | Allerheiligen | ja | **nein** | **nur NRW** |
| 25./26.12.2027 | Sa/So | Weihnachten | ja | ja | fallen aufs Wochenende → kein Zusatztag; 24.12. (Fr) ist kein gesetzlicher Feiertag |

Fronleichnam in Thüringen: Das Gesetz erlaubt ihn per Verordnung nur für Gemeinden mit überwiegend katholischer Bevölkerung
([§ 2 Abs. 2 ThürFGtG](https://www.kirchenrecht-ekm.de/pdf/9627.pdf)). Ob Eisenach oder die Felsgebiete dazu gehören, wurde nicht gefunden;
wahrscheinlich nicht ⚠️. Nachbarland **Hessen** hat Fronleichnam als Feiertag ([schulferien.org](https://www.schulferien.org/deutschland/feiertage/2027/)) —
Eisenach liegt an der Grenze zu Hessen, also eher Andrang aus Hessen ⚠️ (Einschätzung).

### 1.1 Lange Wochenenden (mindestens 3 Tage) Mai bis Dezember 2027

„Frei“ heißt: Wochenende + gesetzlicher Feiertag. Brückentage brauchen einen Urlaubstag.

| # | Zeitraum | Tage | Grund | Gilt für | Brückentag |
|---|---|---|---|---|---|
| A | Do 6.5. – So 9.5. | 4 (nur mit Brückentag am Stück) | Christi Himmelfahrt | NRW + Thüringen | **Fr 7.5.** (in Thüringen schulfrei, s. Ferien) |
| B | Sa 15.5. – Mo 17.5. | 3 | Pfingsten | NRW + Thüringen | – (Di 18.5. in NRW schulfrei, kein Feiertag) |
| C | Do 27.5. – So 30.5. | 4 | Fronleichnam | **nur NRW** (Thüringen: normaler Werktag ⚠️) | **Fr 28.5.** |
| D | Sa 18.9. – Mo 20.9. | 3 | Weltkindertag | **nur Thüringen** — wer in NRW arbeitet, braucht Mo 20.9. Urlaub | (für NRW: Mo 20.9. als Urlaubstag) |
| E | Sa 30.10. – Mo 1.11. | 3 | Allerheiligen (+ Reformationstag So 31.10. in Thüringen) | **nur NRW** (Thüringen: Mo normaler Werktag) | – |

Keine langen Wochenenden durch Feiertage: **Juni, Juli, August** (kein Feiertag), **3. Oktober** (Sonntag), **Weihnachten** (Sa/So).
Dort geht ein langes Wochenende nur mit Urlaubstag.

## 2. Schulferien 2027 (Hinweis auf vollen Fels und Stau)

Quelle: KMK-Ferienkalender [Schuljahr 2026/27](https://www.kmk.org/fileadmin/Dateien/pdf/Ferienkalender/FER2026_27.pdf) und
[2027/28](https://www.kmk.org/fileadmin/Dateien/pdf/Ferienkalender/FER2027_28.pdf) (beide „Stand: 09.10.2025“); gleiche Termine bei
[schulferien.org](https://www.schulferien.org/deutschland/ferien/2027/). Die KMK schreibt, verbindlich sind die Schulverwaltungen der Länder.

| Ferien | NRW | Thüringen |
|---|---|---|
| Winter | – | 1.2. – 6.2. |
| Ostern | 22.3. – 3.4. | 22.3. – 3.4. |
| Himmelfahrt/Pfingsten | 18.5. (beweglicher Ferientag) | 7.5. (Brückentag nach Himmelfahrt) |
| Sommer | 19.7. – 31.8. | 10.7. – 20.8. |
| Herbst | 23.10. – 6.11. | 9.10. – 23.10. |
| Weihnachten | 24.12.2027 – 8.1.2028 | 23.12. – 31.12.2027 |

Was das für die Kandidaten heißt (Einschätzung ⚠️, Andrang am Fels ist nirgends gezählt):
- **A Himmelfahrt:** Thüringen schulfrei am Fr 7.5. → Familien und Einheimische unterwegs, voll.
- **B Pfingsten:** bundesweit frei, in NRW Di 18.5. schulfrei → Stau auf der A4/A44 wahrscheinlich.
- **C Fronleichnam:** in Thüringen normaler Schultag und Werktag → Thüringer Kletterer erst am Wochenende; Andrang aus Hessen möglich.
- **D Weltkindertag:** keine Schulferien, aber Feiertag in Thüringen → Einheimische am Fels.
- **E Allerheiligen:** mitten in den **NRW-Herbstferien** (23.10.–6.11.) → Stau auf der Anreise; Thüringer Herbstferien enden am 23.10.

## 3. Klima Eisenach / Thüringer Wald

**Quelle:** DWD, vieljährige Mittelwerte **Normalperiode 1991–2020**, Station **Eisenach** (ID 7368, 312 m)
([Temperatur](https://opendata.dwd.de/climate_environment/CDC/observations_germany/climate/multi_annual/mean_91-20/Temperatur_1991-2020.txt),
[Niederschlag](https://opendata.dwd.de/climate_environment/CDC/observations_germany/climate/multi_annual/mean_91-20/Niederschlag_1991-2020.txt),
[Sonnenscheindauer](https://opendata.dwd.de/climate_environment/CDC/observations_germany/climate/multi_annual/mean_91-20/Sonnenscheindauer_1991-2020.txt),
[Stationsliste](https://opendata.dwd.de/climate_environment/CDC/observations_germany/climate/multi_annual/mean_91-20/Temperatur_1991-2020_Stationsliste.txt)).
⚠️ Die Station Eisenach misst erst seit Nov. 2007; der DWD ergänzt die Normalwerte dort laut
[Beschreibung](https://opendata.dwd.de/climate_environment/CDC/observations_germany/climate/multi_annual/mean_91-20/Beschreibung_Datenquelle.txt) (Datenquelle 42/43) aus anderen Werten.

**Regentage** (Tage mit mindestens 1 mm) gibt es in diesen DWD-Dateien nicht. Eigene Auszählung ⚠️ aus den DWD-Tageswerten der Station
**Waltershausen** (ID 5335, 352 m, zwischen Winterstein und Lauchagrund), 1991–2020
([tageswerte_RR_05335](https://opendata.dwd.de/climate_environment/CDC/observations_germany/climate/daily/more_precip/historical/tageswerte_RR_05335_19450101_20251231_hist.zip)).
Rund ein Viertel der Tage fehlt in der Reihe; hochgerechnet auf volle Monate.

| Monat | Mitteltemperatur (Eisenach) | Niederschlag (Eisenach) | Regentage ≥ 1 mm (Waltershausen) ⚠️ | Sonnenstunden (Eisenach) |
|---|---|---|---|---|
| Mai | 12,8 °C | 69 mm | ca. 9 | 203 h |
| Juni | 16,0 °C | 62 mm | ca. 10 | 209 h |
| Juli | 18,1 °C | 82 mm | ca. 10–11 | 217 h |
| August | 17,7 °C | 64 mm | ca. 9–10 | 205 h |
| September | 13,5 °C | 58 mm | ca. 9 | 149 h |
| Oktober | 8,9 °C | 56 mm | ca. 10 | 98 h |
| November | 4,5 °C | 56 mm | ca. 11 | 47 h |
| Dezember | 1,4 °C | 58 mm | ca. 11 | 37 h |

**Höhe beachten:** Die Felsen liegen höher und nasser als Eisenach. Station **Tabarz** (415 m, nahe Lauchagrund): Mai 79 mm, Sept. 79 mm, Jahr 937 mm
(Eisenach 694 mm); **Großer Inselsberg** (913 m): Mai 9,4 °C, Sept. 10,4 °C (gleiche DWD-Dateien wie oben).

**November und Dezember (kurz):** Mittel 4,5 °C bzw. 1,4 °C, unter 50 Sonnenstunden, Sonnenuntergang vor 17 Uhr (Abschnitt 4).
Einschätzung ⚠️: Draußen klettern geht dann nur an einzelnen trockenen, sonnigen Tagen und kurz; für ein geplantes Wochenende mit
4 Personen **nicht geeignet**. Ein Ausweichen in eine Halle wäre nötig (nicht recherchiert).

## 4. Sonnenuntergang Eisenach (Tageslicht zum Klettern)

Quelle: [timeanddate.de, Sonne Eisenach](https://www.timeanddate.de/sonne/deutschland/eisenach?month=5&year=2027) (Monate 5–12/2027 abgerufen;
Parameter `month=` ändern). Ortszeit, bis 31.10. Sommerzeit. Stichproben mit eigener Formel (NOAA-Näherung) nachgerechnet, Abweichung ≤ 2 min.

| Tag | Sonnenaufgang | Sonnenuntergang | Ende bürgerl. Dämmerung | Tageslänge |
|---|---|---|---|---|
| 1. Mai | 05:52 | 20:39 | 21:17 | 14 h 47 min |
| 15. Mai | 05:29 | 21:01 | 21:42 | 15 h 32 min |
| 31. Mai | 05:11 | 21:22 | 22:06 | 16 h 11 min |
| 15. Juni | 05:03 | 21:34 | 22:21 | 16 h 31 min |
| 15. Juli | 05:21 | 21:27 | 22:10 | 16 h 06 min |
| 15. August | 06:05 | 20:40 | 21:17 | 14 h 35 min |
| 15. September | 06:53 | 19:33 | 20:06 | 12 h 40 min |
| 20. September | 07:01 | 19:22 | 19:55 | 12 h 21 min |
| 15. Oktober | 07:41 | 18:26 | 19:00 | 10 h 46 min |
| 31. Oktober (Winterzeit) | 07:08 | 16:55 | 17:29 | 9 h 47 min |
| 15. November | 07:34 | 16:31 | ca. 17:08 ⚠️ (eigene Rechnung; Abruf lieferte 17:48, offensichtlich falsch) | 8 h 57 min |
| 15. Dezember | 08:14 | 16:12 | 16:51 | 7 h 57 min |

## 5. Sperrungen je Fels und Kandidat (verbindlich, ADR 0007)

**Lage der Quellen:** Es gibt **keine öffentliche Sperrliste für 2027** (sie wird jedes Jahr neu festgelegt). Die Thüringer Sperrliste
des Landesverbands war am 19.12.2026 nicht erreichbar, die DAV-Felsinfo nennt keine einzelnen Felsen. Die einzigen felsgenauen
Angaben sind alte Meldungen auf kvfl.com (2007–2013), gesammelt in [klettergebiete.md, Abschnitt 5](klettergebiete.md#5-sperrungen-nicht-bekletterbar-vor-der-fahrt-prüfen)
(Idee 0011). Deshalb steht **nirgends `frei`** — dafür fehlt jede Quelle.

**Typische Brutsperrzeiten** (nicht Thüringen-spezifisch) laut [DAV: Klettern und Vogelschutz](https://www.alpenverein.de/artikel/klettern-und-vogelschutz_39bd665c-a579-4a14-bfc4-220d3ac9ca16)
(zuletzt geändert 9.3.2023): allgemein „von Januar/Februar bis Juni/Juli“; Beispiele: Frankenjura Wanderfalke 1.2.–30.6., Uhu 1.1.–31.7.;
Elbsandstein Wanderfalke 15.2.–30.6., Uhu 15.1.–15.8. Ohne Brut oder nach dem Ausfliegen wird früher freigegeben.
Im Lauchagrund ist der Habichtskopf laut kvfl „im Normalfall … jedes Jahr bis 31. Juli gesperrt“ ([kvfl.com, 11.4.2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/) ⚠️).
→ Alle **Mai-Termine** liegen mitten in diesen Zeiten, **September und Oktober** danach ⚠️.

| Fels (aus Idee 0002) | A Himmelfahrt 6.–9.5. | B Pfingsten 15.–17.5. | C Fronleichnam 27.–30.5. | D Weltkindertag 18.–20.9. | E Allerheiligen 30.10.–1.11. | Quelle, Bezugsjahr |
|---|---|---|---|---|---|---|
| Hangstein + Bärenfalle | unklar, vorher prüfen — **Wanderfalken-Sperre wahrscheinlich** ⚠️ | unklar, vorher prüfen — Wanderfalke wahrscheinlich ⚠️ | unklar, vorher prüfen — Wanderfalke wahrscheinlich ⚠️ | unklar, vorher prüfen | unklar, vorher prüfen | [kvfl.com, 30.4.2013](https://kvfl.com/blog/freigabe-nordoestlicher-hangstein/751/): Wanderfalke brütet, Horst wechselt, NO-Hangstein 2013 freigegeben (Bezugsjahr **2013**) ⚠️ |
| Felsen südlich der Wartburg ⚠️ | unklar, vorher prüfen (Naturschutzgebiet, ob Klettern erlaubt ist, unklar) | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | Suchergebnis zu `climb.spider-net.de`, ca. 10 Jahre alt, Bezugsjahr k. A. ⚠️ |
| Lauchagrund (übrige Felsen) | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | Vogelbrut-Sperren je Fels und Jahr ([kvfl.com, 2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/)) ⚠️ |
| ↳ Lauchagrund – Habichtskopf | **gesperrt** (Brutzeit Falke, bis 31.7.) ⚠️ | **gesperrt** (Brutzeit Falke, bis 31.7.) ⚠️ | **gesperrt** (Brutzeit Falke, bis 31.7.) ⚠️ | unklar, vorher prüfen (Sperre laut Quelle bis 31.7., also vorbei; Freigabe nicht belegt) | unklar, vorher prüfen (wie D) | [kvfl.com, 11.4.2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/): „im Normalfall … jedes Jahr bis 31. Juli gesperrt“, Beginn k. A.; 2007 ausnahmsweise frei (Bezugsjahr **2007**) ⚠️ |
| ↳ Lauchagrund – Teufelsgrat | unklar, vorher prüfen — Falkenbrut möglich ⚠️ | unklar, vorher prüfen — Falkenbrut möglich ⚠️ | unklar, vorher prüfen — Falkenbrut möglich ⚠️ | unklar, vorher prüfen | unklar, vorher prüfen | [kvfl.com, 11.4.2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/): 2007 Ausstiege von drei Wegen gesperrt, Zeitraum k. A. (Bezugsjahr **2007**) ⚠️ |
| Meisenstein | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | keine Sperrangabe gefunden ([klettergebiete.md 3.4](klettergebiete.md#34-meisenstein-und-treppenstein-winterstein)) |
| Treppenstein | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | keine Angaben |
| Falkenstein | unklar, vorher prüfen — **befristete Brutsperre erwähnt** ⚠️ | unklar, vorher prüfen — Brutsperre möglich ⚠️ | unklar, vorher prüfen — Brutsperre möglich ⚠️ | unklar, vorher prüfen | unklar, vorher prüfen | [thecrag](https://www.thecrag.com/de/klettern/germany/tambach-dietharz) nur Suchergebnis-Ausschnitt, Bezugsjahr k. A. ⚠️ |
| Felsen am Hülloch | **gesperrt** (ganzjährig, Eigentümer) ⚠️ | **gesperrt** (ganzjährig) ⚠️ | **gesperrt** (ganzjährig) ⚠️ | **gesperrt** (ganzjährig) ⚠️ | **gesperrt** (ganzjährig) ⚠️ | [kvfl.com, 21.2.2011](https://kvfl.com/blog/huelloch-gesperrt/348/): Grundstückseigentümer verbietet Betreten und Klettern (Bezugsjahr **2011**); Aufhebung nicht gefunden ⚠️ |

**Ganzjährig gesperrt / nicht bekletterbar** — Liste und Quellen in [klettergebiete.md, Abschnitt 5.1](klettergebiete.md#51-nicht-bekletterbar):
- **Felsen am Hülloch** (Tambach-Dietharz): ganzjährig gesperrt ⚠️ (Eigentümer, Stand 2011).
- Schlosspark Altenstein (Klettern verboten, Denkmalschutz) — nicht unter unseren Felsen.
- Felsen südlich der Wartburg: unklar, ob Klettern erlaubt ist ⚠️.
- Laut DAV gibt es in Thüringen weitere ganzjährig gesperrte Felsen; welche, ist öffentlich nicht gefunden ⚠️.

**Kurz vor der Fahrt nachsehen:** Stellen und Links in [klettergebiete.md, Abschnitt 5.2](klettergebiete.md#52-vor-der-fahrt-prüfen).
Dort steht auch: Sperrungen und Freigaben wurden in Thüringen in den gefundenen Jahren **im April** gemeldet ⚠️ — für einen Mai-Termin
also Ende April 2027 prüfen und eine Woche vor der Fahrt noch einmal; für September/Oktober kurz vor der Fahrt.

## 6. Gebohrte Routen UIAA 5–6 und 7–8 an freien Felsen

Da **kein Fels sicher `frei`** ist, bleiben je Kandidat **bestätigt 0 Felsen / 0 Routen**. Zur Orientierung: gebohrte Routen, die
öffentliche Quellen nennen (aus [klettergebiete.md](klettergebiete.md), meist kvfl.com 2005 ⚠️; der Kletterführer hat viel mehr):

| Fels | gebohrt UIAA 5–6 | gebohrt UIAA 7–8 | Hinweis |
|---|---|---|---|
| Hangstein + Bärenfalle | 1 (Quark-Sahne-Team 6) | 3 (Leisetreter 7-, Elchtest 7, The Wall II 7) | Balu 6+: Haken k. A., nicht gezählt |
| Lauchagrund – Teufelsgrat | 0 | 1 (Sympathy for the Devil 7-, 4 Bohrlaschen) | |
| Lauchagrund – Aschenbergstein | 2 (Links der Roten 5/6-, Hexenjagd 6) ⚠️ Haken k. A. | 2 (Sensia 100 7-, Kopfschuss 8-) ⚠️ | in der Quelle als gebohrte Routen gelistet, teils ohne Hakenangabe |
| Lauchagrund – Habichtskopf | k. A. | k. A. | |
| Felsen am Hülloch | – | – | **ganzjährig gesperrt** ⚠️, zählt nicht (vorher 5 Routen ≈ UIAA 7- bis 8) |
| Meisenstein | (3 Routen 5 bis 6-, Haken k. A.) | (2 Routen 7- und 8, Haken k. A.) | nicht gezählt |
| Falkenstein, Treppenstein, Wartburg | k. A. | k. A. | |

Je Kandidat, **wenn** die Felsen beim Prüfen offen sind (sonst entsprechend weniger):
- **A, B, C (Mai):** ohne Hangstein (Wanderfalke wahrscheinlich): **2 Routen 5–6, 3 Routen 7–8** ⚠️; mit Hangstein 3 / 6.
  Der gesperrte Habichtskopf ändert die Zahl nicht (dort keine Route öffentlich bekannt).
- **D, E (Sept./Okt.):** alle oben gezählten: **3 Routen 5–6, 6 Routen 7–8** ⚠️.

Diese Zahlen sind nur das, was öffentlich auffindbar ist — für die echte Auswahl zählt der gedruckte Führer.

## 7. Kandidaten im Vergleich

Klima = Monatsmittel Eisenach (Abschnitt 3), Licht = Sonnenuntergang (Abschnitt 4). „Felsen sicher frei“ ist überall 0, weil keine
Sperrliste für 2027 existiert; gezählt sind die 9 Zeilen der Matrix in Abschnitt 5. Die Spalte „Sperr-Risiko“ bewertet, wie
wahrscheinlich weitere Brutsperren sind ⚠️.

| # | Datum | Tage | Feiertag | Klima | Licht | Sperr-Risiko | Ferien / Andrang | Felsen sicher frei | Gesamteindruck ⚠️ |
|---|---|---|---|---|---|---|---|---|---|
| A | Do 6.5. – So 9.5. | 4 mit Brückentag Fr | Himmelfahrt (beide Länder) | 12,8 °C, ~9 Regentage, 203 h Sonne | SU ~20:45 | **hoch** (mitten in der Brutzeit; Habichtskopf gesperrt, Hangstein, Teufelsgrat, Falkenstein fraglich) | Thüringen Fr schulfrei → voll | 0 (2 gesperrt, 7 unklar) | mittel |
| B | Sa 15.5. – Mo 17.5. | 3 | Pfingsten (beide Länder) | wie A | SU ~21:00 | **hoch** (wie A) | bundesweit frei, NRW Di schulfrei → voll, Stau | 0 (2 gesperrt, 7 unklar) | eher schwach |
| C | Do 27.5. – So 30.5. | 4 mit Brückentag Fr | Fronleichnam (**nur NRW**) | wie A | SU ~21:20 | **hoch** (wie A), etwas später in der Saison (frühere Freigabe möglich ⚠️) | Thüringen Werktag → Do/Fr ruhiger; Hessen frei | 0 (2 gesperrt, 7 unklar) | mittel bis gut |
| D | Sa 18.9. – Mo 20.9. | 3 | Weltkindertag (**nur Thüringen**; NRW: Mo Urlaub) | 13,5 °C, ~9 Regentage, 149 h Sonne | SU 19:22 | **niedrig** (nach allen gefundenen Brutzeiten inkl. Habichtskopf bis 31.7.) | keine Ferien; Thüringer haben frei | 0 (1 gesperrt: Hülloch, 8 unklar) | **gut** |
| E | Sa 30.10. – Mo 1.11. | 3 | Allerheiligen (**nur NRW**) | 8,9 °C, ~10 Regentage, 98 h Sonne | SU 16:55 (Winterzeit) | niedrig (wie D) | NRW-Herbstferien → Stau; Thüringen Mo Werktag | 0 (1 gesperrt: Hülloch, 8 unklar) | schwach (kalt, kurz) |

Nach ADR 0007 fallen Wochenenden mit gesperrten oder wahrscheinlich gesperrten wichtigen Felsen nach hinten: Das betrifft A–C
(Habichtskopf gesperrt, Hangstein, Teufelsgrat und Falkenstein fraglich). Für die übrigen Felsen im Lauchagrund ist keine Sperre
bekannt, aber auch keine Freigabe.

## 8. [Vorschlag] Top 3

Nichts davon ist entschieden; vor jeder Entscheidung die Sperrliste prüfen (Abschnitt 5). Die neuen Sperr-Angaben aus Idee 0011
ändern die Reihenfolge nicht, sie stärken Platz 1.

1. **[Vorschlag] D — Sa 18. bis Mo 20. September 2027 (2. Jahreshälfte).** Nach allen gefundenen Brutzeiten (auch Habichtskopf
   bis 31.7.), noch 13,5 °C im Mittel, Licht bis 19:20. Nachteil: Wer in NRW arbeitet, braucht den Montag als Urlaubstag; Thüringer
   haben frei. Alternativ Fr–So.
2. **[Vorschlag] C — Do 27. bis So 30. Mai 2027 (Mai/Juni).** 4 Tage mit einem Brückentag, in Thüringen Werktag (ruhiger am Fels),
   lange Tage. Nachteil: noch Brutzeit — Habichtskopf gesperrt, Hangstein (Wanderfalke), Teufelsgrat und Falkenstein fraglich;
   Plan auf die übrigen Felsen im Lauchagrund und den Meisenstein stützen, sofern dort nichts gesperrt ist. Hülloch fällt ganz weg.
3. **[Vorschlag] A — Do 6. bis So 9. Mai 2027 (Mai/Juni).** 4 Tage mit Brückentag, aber früher in der Brutzeit und in Thüringen voller
   (schulfreier Brückentag).

Pfingsten (B) und Allerheiligen (E) fallen nach hinten: B kurz und voll, E kalt und dunkel.
