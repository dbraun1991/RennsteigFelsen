# Termin-Optionen 2027 — Wochenenden Fr–Mo, Mai bis Oktober

Recherche zu [Idee 0005](../ideas/0005-recherche-termin-optionen.md), umgestellt auf das Modell Fr–Mo in
[Idee 0014](../ideas/0014-termine-ohne-feiertag.md) ([ADR 0008](../adrs/0008-weekend-fri-to-mon-with-workation-no-inquiries.md)). Abrufdatum: **2026-12-19**.
⚠️ = unsicher, alt, eigene Rechnung oder nur aus einem Suchergebnis. **Entschieden wird hier nichts** — das macht die Gruppe.

Rahmen: 4 Personen, Start Duisburg (NRW), Base bei Eisenach (Thüringen), gebohrte Routen, Fokus UIAA 5–6, an starken Tagen 7–8
([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md), ersetzt ADR 0005). **Sperrungen sind verbindlich** (ADR 0007).
Die Felsen und ihr Sperr-Stand kommen aus der Recherche zu Idee 0002: [klettergebiete.md](klettergebiete.md).

**Modell Fr–Mo** ([ADR 0008](../adrs/0008-weekend-fri-to-mon-with-workation-no-inquiries.md)): Jeder Termin geht von **Freitag bis Montag**
an der Base bei Eisenach. **Fr und Mo sind Workation** (wir arbeiten von der Base aus), dafür braucht niemand Urlaub. **Sa und So sind
volle Klettertage.** Ist Fr oder Mo ein Feiertag, wird daraus ein dritter voller Klettertag. Fr und Mo nach Feierabend klettern geht nur,
solange es hell ist (Abschnitt 4 und 7). Es gibt **keine Anfragen** an Verbände, Felsbetreuer oder Behörden (ADR 0008); Sperrzeiten
kommen aus öffentlichen Quellen und aus dem gedruckten Kletterführer.

> **Ende April 2027 nachsehen und die Sperrzeiten im Kletterführer prüfen.** Für 2027 gibt es noch keine Sperrliste (Abschnitt 5).
> Bei einem Termin im Mai/Juni Ende April 2027 prüfen und eine Woche vor der Fahrt noch einmal; bei einem Termin ab August kurz vor
> der Fahrt. Sperrungen sind verbindlich ([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)).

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

### 1.1 Feiertage im Modell Fr–Mo (bisherige Kandidaten A–E)

Bis 2026-12-19 (Idee 0005) zählten hier nur lange Wochenenden mit Feiertag, teils mit Brückentag als Urlaubstag. Nach
[ADR 0008](../adrs/0008-weekend-fri-to-mon-with-workation-no-inquiries.md) geht jeder Kandidat von **Fr bis Mo**; ein Feiertag zählt nur,
wenn er auf Fr oder Mo fällt (dann 3 volle Klettertage). Die Kandidaten A–E heißen weiter so, umgestellt auf Fr–Mo:

| # | bisher | jetzt (Fr–Mo) | volle Klettertage | Feiertag im Zeitraum | Anmerkung |
|---|---|---|---|---|---|
| A | Do 6.5. – So 9.5. | **Fr 7.5. – Mo 10.5.** | 2 | Christi Himmelfahrt Do 6.5. liegt **davor** | Fr 7.5. (Brückentag) ist Workation; in Thüringen schulfrei. Anreise schon am Feiertag Do möglich ⚠️ (eigene Überlegung, außerhalb des Modells) |
| B | Sa 15.5. – Mo 17.5. | **Fr 14.5. – Mo 17.5.** | **3** | Pfingstmontag 17.5. (NRW + Thüringen) | einziger Termin Mai/Juni mit 3 Klettertagen |
| C | Do 27.5. – So 30.5. | **Fr 28.5. – Mo 31.5.** | 2 | Fronleichnam Do 27.5. (**nur NRW**) liegt **davor** | Fr 28.5. ist Workation; in Thüringen Werktag. Anreise am Feiertag Do möglich ⚠️ (wie A) |
| D | Sa 18.9. – Mo 20.9. | **Fr 17.9. – Mo 20.9.** | 2, **3 nur wenn der Mo für euch frei ist** ⚠️ | Weltkindertag Mo 20.9. (**nur Thüringen**) | Ob der Thüringer Feiertag bei Workation für jemanden mit Arbeitgeber in NRW frei ist, ist nicht recherchiert ⚠️ — das weiß jede:r selbst |
| E | Sa 30.10. – Mo 1.11. | **Fr 29.10. – Mo 1.11.** | **3** | Allerheiligen Mo 1.11. (**nur NRW**); Reformationstag So 31.10. (nur Thüringen) | Sommerzeit endet So 31.10.; Mo Sonnenuntergang 16:55 |

Feiertage am Samstag oder Sonntag (1.5., 3.10., 31.10.) bringen keinen Zusatztag. Alle Wochenenden Mai bis Oktober 2027 stehen in
**Abschnitt 7**; Wochentage mit Python `datetime` nachgerechnet.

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
- **A Fr 7.–Mo 10.5. (nach Himmelfahrt):** Thüringen schulfrei am Fr 7.5. → Familien und Einheimische unterwegs, voll.
- **B Fr 14.–Mo 17.5. (Pfingsten):** bundesweit frei, in NRW Di 18.5. schulfrei → Stau auf der A4/A44 wahrscheinlich.
- **C Fr 28.–Mo 31.5. (nach Fronleichnam):** in Thüringen normaler Schultag und Werktag → am Fr ruhiger am Fels; Andrang aus Hessen am Do/Fr möglich.
- **D Fr 17.–Mo 20.9. (Weltkindertag):** keine Schulferien, aber Feiertag in Thüringen → Einheimische am Fels.
- **E Fr 29.10.–Mo 1.11. (Allerheiligen):** mitten in den **NRW-Herbstferien** (23.10.–6.11.) → Stau auf der Anreise; Thüringer Herbstferien enden am 23.10.
- **Sommer:** Die Wochenenden Fr 9.7. bis Mo 30.8. liegen in den Sommerferien von Thüringen (10.7.–20.8.) oder NRW (19.7.–31.8.),
  vom 16.7. bis 23.8. in beiden → Stau und volle Felsen wahrscheinlicher. **Herbst:** 8.10. bis 25.10. Thüringer Herbstferien,
  ab 23.10. NRW. Je Wochenende: Abschnitt 7.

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

**Feierabend-Klettern Fr und Mo** (Modell Fr–Mo, ADR 0008): Gerechnet ist die Zeit von **17 Uhr bis Sonnenuntergang**. Den
Sonnenuntergang für jeden Fr und Mo von Mai bis Oktober 2027 ist mit derselben NOAA-Näherung gerechnet (Eisenach Markt,
50,9747 N / 10,3198 O) und an den Tagen der Tabelle oben gegen timeanddate geprüft: Abweichung ≤ 2 min ⚠️ (eigene Rechnung). Werte
je Wochenende in Abschnitt 7. Davon geht die Fahrt ab: ab Eisenach ca. 30 min zum Meisenstein, ca. 35 min in den Lauchagrund
([klettergebiete.md, Abschnitt 2](klettergebiete.md#2-vergleichstabelle)), plus Zustieg. Faustregel [Vorschlag]: ab etwa 3 h Licht nach
17 Uhr (Mai bis Anfang September) lohnt sich ein Feierabend am Fels; unter 2 h (ab Oktober) kaum noch.

## 5. Sperrungen je Fels und Zeitraum (verbindlich, ADR 0007)

**Lage der Quellen:** Es gibt **keine öffentliche Sperrliste für 2027** (sie wird jedes Jahr neu festgelegt). Die Thüringer Sperrliste
des Landesverbands war am 19.12.2026 nicht erreichbar, die DAV-Felsinfo nennt keine einzelnen Felsen. Die einzigen felsgenauen
Angaben sind alte Meldungen auf kvfl.com (2007–2013), gesammelt in [klettergebiete.md, Abschnitt 5](klettergebiete.md#5-sperrungen-nicht-bekletterbar-vor-der-fahrt-prüfen)
(Idee 0011). Deshalb steht **nirgends `frei`** — dafür fehlt jede Quelle.

**Typische Brutsperrzeiten** (nicht Thüringen-spezifisch) laut [DAV: Klettern und Vogelschutz](https://www.alpenverein.de/artikel/klettern-und-vogelschutz_39bd665c-a579-4a14-bfc4-220d3ac9ca16)
(zuletzt geändert 9.3.2023): allgemein „von Januar/Februar bis Juni/Juli“; Beispiele: Frankenjura Wanderfalke 1.2.–30.6., Uhu 1.1.–31.7.;
Elbsandstein Wanderfalke 15.2.–30.6., Uhu 15.1.–15.8. Ohne Brut oder nach dem Ausfliegen wird früher freigegeben.
Im Lauchagrund ist der Habichtskopf laut kvfl „im Normalfall … jedes Jahr bis 31. Juli gesperrt“ ([kvfl.com, 11.4.2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/) ⚠️).
→ Alle Termine **Mai und Juni** liegen mitten in diesen Zeiten, **Juli** am Ende (Habichtskopf noch gesperrt), **August bis Oktober**
danach ⚠️.

> **Ende April 2027 nachsehen und die Sperrzeiten im Kletterführer prüfen.** Der gedruckte Kletterführer ist vor Kurzem erschienen,
> seine Sperrzeiten gelten als aktuell ([ADR 0008](../adrs/0008-weekend-fri-to-mon-with-workation-no-inquiries.md)).
> Bitte hier die Seite eintragen: Sperrzeiten im Führer S. ?. Keine Anfragen an Verbände oder Behörden (ADR 0008).

Die Matrix fasst die Wochenenden (Abschnitt 7) nach Zeiträumen mit **gleicher Sperrlage** zusammen. Mai/Juni und Juli haben dieselben
Werte; Juli steht trotzdem extra, weil dort das Ende der typischen Brutzeit liegt.

| Fels (aus Idee 0002) | **Mai/Juni** — Fr 30.4.–Mo 3.5. bis Fr 25.–Mo 28.6. (Wochenenden 1–9, darin A, B, C) | **Juli** — Fr 2.–Mo 5.7. bis Fr 30.7.–Mo 2.8. (Wochenenden 10–14) | **August bis Oktober** — Fr 6.–Mo 9.8. bis Fr 29.10.–Mo 1.11. (Wochenenden 15–27, darin D, E) | Quelle, Bezugsjahr |
|---|---|---|---|---|
| Hangstein + Bärenfalle | unklar, vorher prüfen — **Wanderfalken-Sperre wahrscheinlich** ⚠️ | unklar, vorher prüfen — Wanderfalke möglich (typisch bis 30.6.) ⚠️ | unklar, vorher prüfen | [kvfl.com, 30.4.2013](https://kvfl.com/blog/freigabe-nordoestlicher-hangstein/751/): Wanderfalke brütet, Horst wechselt, NO-Hangstein 2013 freigegeben (Bezugsjahr **2013**) ⚠️ |
| Felsen südlich der Wartburg ⚠️ | unklar, vorher prüfen (Naturschutzgebiet, ob Klettern erlaubt ist, unklar) | unklar, vorher prüfen | unklar, vorher prüfen | Suchergebnis zu `climb.spider-net.de`, ca. 10 Jahre alt, Bezugsjahr k. A. ⚠️ |
| Lauchagrund (übrige Felsen) | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | Vogelbrut-Sperren je Fels und Jahr ([kvfl.com, 2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/)) ⚠️ |
| ↳ Lauchagrund – Habichtskopf | **gesperrt** (Brutzeit Falke, bis 31.7.) ⚠️ | **gesperrt** (bis 31.7.; am Wochenende 30.7.–2.8. Fr und Sa) ⚠️ | unklar, vorher prüfen (Sperre laut Quelle bis 31.7., also vorbei; Freigabe nicht belegt) | [kvfl.com, 11.4.2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/): „im Normalfall … jedes Jahr bis 31. Juli gesperrt“, Beginn k. A.; 2007 ausnahmsweise frei (Bezugsjahr **2007**) ⚠️ |
| ↳ Lauchagrund – Teufelsgrat | unklar, vorher prüfen — Falkenbrut möglich ⚠️ | unklar, vorher prüfen — Falkenbrut möglich ⚠️ | unklar, vorher prüfen | [kvfl.com, 11.4.2007](https://kvfl.com/blog/vogelbrut-am-teufelsgrat-habichtskopf-frei-gegeben/154/): 2007 Ausstiege von drei Wegen gesperrt, Zeitraum k. A. (Bezugsjahr **2007**) ⚠️ |
| Meisenstein | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | keine Sperrangabe gefunden ([klettergebiete.md 3.4](klettergebiete.md#34-meisenstein-und-treppenstein-winterstein)) |
| Treppenstein | unklar, vorher prüfen | unklar, vorher prüfen | unklar, vorher prüfen | keine Angaben |
| Falkenstein | unklar, vorher prüfen — **befristete Brutsperre erwähnt** ⚠️ | unklar, vorher prüfen — Brutsperre möglich ⚠️ | unklar, vorher prüfen | [thecrag](https://www.thecrag.com/de/klettern/germany/tambach-dietharz) nur Suchergebnis-Ausschnitt, Bezugsjahr k. A. ⚠️ |
| Felsen am Hülloch | **gesperrt** (ganzjährig, Eigentümer) ⚠️ | **gesperrt** (ganzjährig) ⚠️ | **gesperrt** (ganzjährig) ⚠️ | [kvfl.com, 21.2.2011](https://kvfl.com/blog/huelloch-gesperrt/348/): Grundstückseigentümer verbietet Betreten und Klettern (Bezugsjahr **2011**); Aufhebung nicht gefunden ⚠️ |
| **Summe (9 Felsen)** frei · gesperrt · unklar | 0 · 2 · 7 | 0 · 2 · 7 | 0 · 1 · 8 | |

Anfang August: Uhu-Sperren laufen andernorts bis 15.8. (Elbsandstein, DAV); für unsere Felsen keine Uhu-Angabe gefunden ⚠️.

**Ganzjährig gesperrt / nicht bekletterbar** — Liste und Quellen in [klettergebiete.md, Abschnitt 5.1](klettergebiete.md#51-nicht-bekletterbar):
- **Felsen am Hülloch** (Tambach-Dietharz): ganzjährig gesperrt ⚠️ (Eigentümer, Stand 2011).
- Schlosspark Altenstein (Klettern verboten, Denkmalschutz) — nicht unter unseren Felsen.
- Felsen südlich der Wartburg: unklar, ob Klettern erlaubt ist ⚠️.
- Laut DAV gibt es in Thüringen weitere ganzjährig gesperrte Felsen; welche, ist öffentlich nicht gefunden ⚠️.

**Kurz vor der Fahrt nachsehen:** Stellen und Links in [klettergebiete.md, Abschnitt 5.2](klettergebiete.md#52-vor-der-fahrt-prüfen).
Dort steht auch: Sperrungen und Freigaben wurden in Thüringen in den gefundenen Jahren **im April** gemeldet ⚠️ — für einen Termin im Mai/Juni
also Ende April 2027 prüfen und eine Woche vor der Fahrt noch einmal; für August bis Oktober kurz vor der Fahrt.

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

Je Zeitraum der Matrix, **wenn** die Felsen beim Prüfen offen sind (sonst entsprechend weniger):
- **Mai/Juni und Juli (darin A, B, C):** ohne Hangstein (Wanderfalke wahrscheinlich): **2 Routen 5–6, 3 Routen 7–8** ⚠️; mit Hangstein 3 / 6.
  Der gesperrte Habichtskopf ändert die Zahl nicht (dort keine Route öffentlich bekannt).
- **August bis Oktober (darin D, E):** alle oben gezählten: **3 Routen 5–6, 6 Routen 7–8** ⚠️.

Diese Zahlen sind nur das, was öffentlich auffindbar ist — für die echte Auswahl zählt der gedruckte Führer.

## 7. Alle Wochenenden Mai bis Oktober 2027 (Fr–Mo)

Modell aus [ADR 0008](../adrs/0008-weekend-fri-to-mon-with-workation-no-inquiries.md): Fr und Mo Workation an der Base, Sa und So volle
Klettertage, Feiertag am Fr oder Mo = dritter voller Klettertag. Gezählt sind alle 27 Wochenenden, deren Samstag im Mai bis Oktober 2027
liegt; Wochentage mit Python `datetime` nachgerechnet. A–E = die bisherigen Kandidaten (Abschnitt 1.1).

- **Feierabend-Klettern:** Sonnenuntergang Fr / Mo (eigene Rechnung, an Abschnitt 4 geprüft ⚠️) und Licht von 17 Uhr bis
  Sonnenuntergang, auf ¼ h gerundet. Davon gehen ca. 30–35 min Fahrt plus Zustieg ab.
- **Ferien:** Abschnitt 2 (KMK). TH = Thüringen.
- **Felsen:** die 9 Zeilen der Matrix in Abschnitt 5, als frei · gesperrt · unklar. **Frei ist nirgends**, weil keine Quelle es
  belegt (ADR 0007). Gesperrt: bis 31.7. Habichtskopf und Hülloch, danach nur Hülloch (ganzjährig).
- **Klima** je Monat: Abschnitt 3 (Mai 12,8 °C · Juni 16,0 · Juli 18,1 · Aug. 17,7 · Sept. 13,5 · Okt. 8,9 °C, Eisenach).
- **Gesamteindruck:** eigene Einschätzung aus Sperrlage, Licht, Klima und Ferien ⚠️ — nichts davon ist entschieden.

| # | Datum (Fr–Mo) | volle Klettertage | Feierabend-Klettern Fr / Mo: Sonnenuntergang → Licht ab 17 Uhr ⚠️ | Ferien NRW / Thüringen | Felsen (von 9) frei · gesperrt · unklar | Gesamteindruck [Vorschlag] ⚠️ |
|---|---|---|---|---|---|---|
| 1 | Fr 30.4. – Mo 3.5. | 2 · Sa 1.5. Feiertag (kein Zusatztag) | SU 20:37 / 20:41 → ca. 3½ h / 3¾ h | – | 0 · **2** · 7 | mittel — früh in der Brutzeit |
| 2 | A Fr 7.5. – Mo 10.5. | 2 · Do 6.5. Himmelfahrt davor | SU 20:48 / 20:52 → ca. 3¾ h / 3¾ h | TH: Fr 7.5. schulfrei (Brückentag) | 0 · **2** · 7 | mittel — Brutzeit; Anreise schon am Feiertag Do möglich ⚠️; TH Fr schulfrei → voll |
| 3 | B Fr 14.5. – Mo 17.5. | **3** (Pfingstmontag, beide Länder) | SU 20:58 → ca. 4 h / Mo ist Feiertag | NRW: Di 18.5. schulfrei (danach) | 0 · **2** · 7 | mittel bis gut — 3 Klettertage, aber Brutzeit, bundesweit frei → voll, Stau |
| 4 | Fr 21.5. – Mo 24.5. | 2 | SU 21:09 / 21:13 → ca. 4¼ h / 4¼ h | – | 0 · **2** · 7 | mittel — Brutzeit |
| 5 | C Fr 28.5. – Mo 31.5. | 2 · Do 27.5. Fronleichnam (nur NRW) davor | SU 21:18 / 21:21 → ca. 4¼ h / 4¼ h | – | 0 · **2** · 7 | mittel — Brutzeit; Anreise schon am Feiertag Do möglich (NRW) ⚠️; TH Werktag → Fr ruhiger |
| 6 | Fr 4.6. – Mo 7.6. | 2 | SU 21:25 / 21:28 → ca. 4½ h / 4½ h | – | 0 · **2** · 7 | mittel bis gut — Juni 16,0 °C, viel Licht; noch Brutzeit |
| 7 | Fr 11.6. – Mo 14.6. | 2 | SU 21:32 / 21:33 → ca. 4½ h / 4½ h | – | 0 · **2** · 7 | mittel bis gut (wie 4.–7.6.) |
| 8 | Fr 18.6. – Mo 21.6. | 2 | SU 21:35 / 21:36 → ca. 4½ h / 4½ h | – | 0 · **2** · 7 | mittel bis gut (wie 4.–7.6.) |
| 9 | Fr 25.6. – Mo 28.6. | 2 | SU 21:37 / 21:37 → ca. 4½ h / 4½ h | – | 0 · **2** · 7 | **gut** — längstes Licht, Ende der typischen Wanderfalken-Sperre (30.6.) ⚠️, keine Ferien |
| 10 | Fr 2.7. – Mo 5.7. | 2 | SU 21:36 / 21:35 → ca. 4½ h / 4½ h | – | 0 · **2** · 7 | mittel bis gut — Juli 18,1 °C, nassester Monat (82 mm); Habichtskopf gesperrt |
| 11 | Fr 9.7. – Mo 12.7. | 2 | SU 21:33 / 21:31 → ca. 4½ h / 4½ h | TH: Sommerferien (ab Sa 10.7.) | 0 · **2** · 7 | mittel — TH-Ferien beginnen |
| 12 | Fr 16.7. – Mo 19.7. | 2 | SU 21:27 / 21:24 → ca. 4½ h / 4½ h | NRW + TH: Sommerferien | 0 · **2** · 7 | mittel — Ferien beider Länder → voll, Stau |
| 13 | Fr 23.7. – Mo 26.7. | 2 | SU 21:20 / 21:16 → ca. 4¼ h / 4¼ h | NRW + TH: Sommerferien | 0 · **2** · 7 | mittel (wie 16.–19.7.) |
| 14 | Fr 30.7. – Mo 2.8. | 2 | SU 21:10 / 21:05 → ca. 4¼ h / 4 h | NRW + TH: Sommerferien | 0 · **2** · 7 (Habichtskopf gesperrt bis Sa 31.7.) | mittel (wie 16.–19.7.) |
| 15 | Fr 6.8. – Mo 9.8. | 2 | SU 20:59 / 20:53 → ca. 4 h / 4 h | NRW + TH: Sommerferien | 0 · **1** · 8 | mittel — Ferien beider Länder; Uhu andernorts bis 15.8. ⚠️ |
| 16 | Fr 13.8. – Mo 16.8. | 2 | SU 20:46 / 20:40 → ca. 3¾ h / 3¾ h | NRW + TH: Sommerferien | 0 · **1** · 8 | mittel (wie 6.–9.8.) |
| 17 | Fr 20.8. – Mo 23.8. | 2 | SU 20:32 / 20:26 → ca. 3½ h / 3½ h | NRW + TH: Sommerferien (TH bis Fr 20.8.) | 0 · **1** · 8 | mittel — Ferien, NRW-Rückreise |
| 18 | Fr 27.8. – Mo 30.8. | 2 | SU 20:18 / 20:11 → ca. 3¼ h / 3¼ h | NRW: Sommerferien (bis 31.8.) | 0 · **1** · 8 | mittel bis gut — nach den Brutzeiten; NRW-Ferienende → Rückreiseverkehr |
| 19 | Fr 3.9. – Mo 6.9. | 2 | SU 20:02 / 19:56 → ca. 3 h / 3 h | – | 0 · **1** · 8 | **gut** — nach den Brutzeiten, keine Ferien, noch ca. 3 h Licht nach 17 Uhr |
| 20 | Fr 10.9. – Mo 13.9. | 2 | SU 19:47 / 19:40 → ca. 2¾ h / 2¾ h | – | 0 · **1** · 8 | **gut** (wie 3.–6.9.) |
| 21 | D Fr 17.9. – Mo 20.9. | 2 (+1 nur wenn der Mo für euch frei ist: Feiertag nur in Thüringen ⚠️) | SU 19:31 / 19:24 → ca. 2½ h / 2½ h | – | 0 · **1** · 8 | gut — Mo Feiertag in TH → Einheimische am Fels |
| 22 | Fr 24.9. – Mo 27.9. | 2 | SU 19:15 / 19:08 → ca. 2¼ h / 2¼ h | – | 0 · **1** · 8 | gut bis mittel — nur noch ca. 2 h Licht nach 17 Uhr |
| 23 | Fr 1.10. – Mo 4.10. | 2 · So 3.10. Feiertag (kein Zusatztag) | SU 18:59 / 18:52 → ca. 2 h / 1¾ h | – | 0 · **1** · 8 | mittel — Oktober 8,9 °C, 98 h Sonne |
| 24 | Fr 8.10. – Mo 11.10. | 2 | SU 18:43 / 18:37 → ca. 1¾ h / 1½ h | TH: Herbstferien | 0 · **1** · 8 | mittel bis schwach — TH-Herbstferien, kühl |
| 25 | Fr 15.10. – Mo 18.10. | 2 | SU 18:28 / 18:22 → ca. 1½ h / 1¼ h | TH: Herbstferien | 0 · **1** · 8 | mittel bis schwach (wie 8.–11.10.) |
| 26 | Fr 22.10. – Mo 25.10. | 2 | SU 18:14 / 18:08 → ca. 1¼ h / 1¼ h | NRW: Herbstferien (ab Sa 23.10.) + TH: Herbstferien (bis Sa 23.10.) | 0 · **1** · 8 | schwach — Herbstferien beider Länder, kühl, kurz |
| 27 | E Fr 29.10. – Mo 1.11. | **3** (Allerheiligen, Mo, nur NRW) | SU 18:00 → ca. 1 h / Mo ist Feiertag | NRW: Herbstferien | 0 · **1** · 8 | schwach bis mittel — 3 Klettertage, aber kalt, dunkel, NRW-Ferien → Stau |

Nach ADR 0007 fallen Wochenenden mit gesperrten oder wahrscheinlich gesperrten wichtigen Felsen nach hinten: Das betrifft alle
Wochenenden bis Anfang August (Habichtskopf gesperrt; Hangstein, Teufelsgrat und Falkenstein fraglich). Für die übrigen Felsen im
Lauchagrund ist keine Sperre bekannt, aber auch keine Freigabe. Ein Wochenende wird nie wegen eines Felsens empfohlen, der dann
gesperrt ist.

## 8. [Vorschlag] Top 3

Neu bewertet nach dem Modell Fr–Mo (Idee 0014). **Nichts davon ist entschieden**; vor jeder Entscheidung die Sperrzeiten im
Kletterführer und Ende April 2027 die Sperrliste prüfen (Abschnitt 5).

1. **[Vorschlag] Fr 3. bis Mo 6. September 2027 (2. Jahreshälfte, Wochenende 19)** — Ausweichtermin Fr 10. bis Mo 13. September.
   Nach allen gefundenen Brutzeiten (auch Habichtskopf bis 31.7.), keine Ferien in NRW und Thüringen, September im Mittel 13,5 °C,
   Fr und Mo noch ca. 3 h Licht nach 17 Uhr. Nur der ganzjährig gesperrte Hülloch fällt weg. Nachteil: nur 2 volle Klettertage.
2. **[Vorschlag] Fr 25. bis Mo 28. Juni 2027 (Mai/Juni, Wochenende 9).** Längstes Licht des Jahres (Sonnenuntergang 21:37, ca. 4½ h
   nach 17 Uhr), Juni im Mittel 16,0 °C, noch keine Sommerferien. Am Ende der typischen Wanderfalken-Sperre (DAV-Beispiele bis 30.6.),
   also bessere Chance auf Freigaben als im Mai ⚠️. Nachteil: Habichtskopf gesperrt, Hangstein, Teufelsgrat und Falkenstein fraglich —
   Plan auf die übrigen Felsen im Lauchagrund und den Meisenstein stützen, sofern dort nichts gesperrt ist.
3. **[Vorschlag] B — Fr 14. bis Mo 17. Mai 2027 (Pfingsten, Mai/Juni, Wochenende 3).** Der einzige Termin im Mai/Juni mit **3 vollen
   Klettertagen**, Fr ca. 4 h Licht nach 17 Uhr. Nachteil: mitten in der Brutzeit (Sperrlage wie Platz 2, Risiko höher), bundesweit
   frei → volle Felsen und Stau.

Weitere Kandidaten: **D (Fr 17.–Mo 20.9.)** ist gut wie Platz 1, der Mo bringt aber nur dann einen dritten Klettertag, wenn er für euch
frei ist (Feiertag nur in Thüringen). **E (Fr 29.10.–Mo 1.11.)** hat 3 Klettertage, ist aber kalt, kurz und mitten in den NRW-Herbstferien.
**A und C** sind im Modell Fr–Mo normale Wochenenden mit 2 Klettertagen (der Feiertag liegt am Do davor) und mitten in der Brutzeit.
November und Dezember sind für ein geplantes Wochenende draußen nicht geeignet (Abschnitt 3).
