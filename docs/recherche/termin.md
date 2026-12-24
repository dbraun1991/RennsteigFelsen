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
solange es hell ist (Abschnitt 4 und 7). Es gibt **keine Anfragen** an Verbände, Felsbetreuer oder Behörden (ADR 0008); Zonen und
Sperrzeiten haben den Stand 12/2026, vom Nutzer übermittelt ([naturschutz-kletterfuehrer.md](naturschutz-kletterfuehrer.md)), ergänzt um öffentliche Quellen.

> **Ende April 2027 nachsehen, Schilder am Fels beachten.** Die Sperrzeiten in Abschnitt 5 haben den Stand Dezember 2026; weitere
> Sperrungen sind am Fels ausgeschildert. Bei einem Termin im Mai/Juni Ende April 2027 prüfen und eine Woche vor der Fahrt noch einmal;
> bei einem Termin ab August kurz vor der Fahrt. Sperrungen sind verbindlich ([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)).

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

**Quelle:** Zonen und Sperrzeiten **Stand 12/2026, vom Nutzer übermittelt**
([naturschutz-kletterfuehrer.md](naturschutz-kletterfuehrer.md), [ADR 0010](../adrs/0010-closure-data-without-guide-reference.md)), neu
gerechnet in [Idee 0023](../ideas/0023-naturschutz-aus-kletterfuehrer.md). Die Zeiträume gelten jedes Jahr. Nicht genannte Felsen
sind Zone 3 und **frei**. **Weitere Sperrungen sind am Fels ausgeschildert** — Ende April 2027 nachsehen, Schilder am Fels beachten.
Ältere Webquellen (kvfl.com 2007–2013, thecrag) stehen als Fußnote in [klettergebiete.md, Abschnitt 3](klettergebiete.md#3-gebiete-im-einzelnen).

> **Ende April 2027 nachsehen, Schilder am Fels beachten.** Bei einem Termin im Mai/Juni Ende April 2027 und eine Woche vor der
> Fahrt noch einmal; bei einem Termin ab August kurz vor der Fahrt. Keine Anfragen an Verbände oder Behörden (ADR 0008).

**Befristete Sperrungen an unseren Felsen** (Stand 12/2026): Nordöstlicher Hangstein 1.3.–15.6. · Meisenstein, mittlerer Teil
1.1.–30.6. · Habichtskopf 1.1.–31.7. · Teufelsgrat, nordöstliche Wand 1.2.–15.7. (Plateau des Schwalbennestes nicht betreten).

Die Matrix fasst die Wochenenden (Abschnitt 7) nach Zeiträumen mit **gleicher Sperrlage** zusammen. Durch die neuen Enddaten
(15.6., 30.6., 15.7., 31.7.) sind es jetzt fünf Zeiträume statt drei. Gezählt werden **11 Zeilen**: Hangstein und Meisenstein sind
in den gesperrten und den freien Teil getrennt; der Teufelsgrat zählt als gesperrt, solange seine Nordostwand gesperrt ist.

| Fels | **I** Fr 30.4.–Mo 3.5. bis Fr 11.–Mo 14.6. (Wochenenden 1–7, darin A, B, C) | **II** Fr 18.–Mo 21.6. bis Fr 25.–Mo 28.6. (8–9) | **III** Fr 2.–Mo 5.7. bis Fr 9.–Mo 12.7. (10–11) | **IV** Fr 16.–Mo 19.7. bis Fr 30.7.–Mo 2.8. (12–14) | **V** Fr 6.–Mo 9.8. bis Fr 29.10.–Mo 1.11. (15–27, darin D, E) | Zone |
|---|---|---|---|---|---|---|
| Hangstein (Nordwestlicher, Südöstlicher) + Bärenfalle | frei | frei | frei | frei | frei | 3 |
| ↳ Nordöstlicher Hangstein | **gesperrt** (1.3.–15.6.) | frei | frei | frei | frei | 3 |
| Felsen südlich der Wartburg ⚠️ | frei | frei | frei | frei | frei | 3 |
| Lauchagrund (übrige Felsen) | frei | frei | frei | frei | frei | 3 |
| ↳ Lauchagrund – Habichtskopf | **gesperrt** (1.1.–31.7.) | **gesperrt** | **gesperrt** | **gesperrt** (Wochenende 14: nur Fr 30.7. und Sa 31.7.) | frei | 2 |
| ↳ Lauchagrund – Teufelsgrat | **gesperrt** (NO-Wand, 1.2.–15.7.) | **gesperrt** (NO-Wand) | **gesperrt** (NO-Wand) | frei | frei | 3 |
| Meisenstein (übrige Teile) | frei | frei | frei | frei | frei | 3 |
| ↳ Meisenstein, mittlerer Teil | **gesperrt** (1.1.–30.6.) | **gesperrt** | frei | frei | frei | 3 |
| Treppenstein | frei | frei | frei | frei | frei | 2 |
| Falkenstein (Schmalwassergrund) | frei | frei | frei | frei | frei | 3 |
| Felsen am Hülloch | frei | frei | frei | frei | frei | 2 |
| **Summe (11 Zeilen)** frei · gesperrt · unklar | 7 · 4 · 0 | 8 · 3 · 0 | 9 · 2 · 0 | 10 · 1 · 0 | 11 · 0 · 0 | |

„frei“ heißt: Stand 12/2026 keine Sperrung; Schilder am Fels gehen vor. Zone 2 = Klettern erlaubt, Neutouren verboten.

**Ganzjährig nicht bekletterbar** (Zone 1) — Liste in [klettergebiete.md, Abschnitt 5.1](klettergebiete.md#51-nicht-bekletterbar):
- im Lauchagrund: Backofenloch, Torstein;
- im Schmalwassergrund: Steinerner Gasthof, Ölsteinklippen, Haussteinklippen, Katzensprung, Salweidwand, Verborgenes Türmchen, Nadelöhr;
- der Falkenstein im Ungeheuren Grund (Friedrichroda/Tabarz) und der Kleine Falkenstein (Kanzlersgrund) — nicht unser Falkenstein;
- Schlosspark Altenstein und weitere Felsen außerhalb unserer Gebiete.
Keiner davon ist eines unserer Ziele. Die **Felsen am Hülloch** standen bis Idee 0023 auf „ganzjährig gesperrt“ (Eigentümer, 2011 ⚠️);
Stand 12/2026 sind sie Zone 2 und frei.

**Kurz vor der Fahrt nachsehen:** Stellen und Links in [klettergebiete.md, Abschnitt 5.2](klettergebiete.md#52-vor-der-fahrt-prüfen).

## 6. Gebohrte Routen UIAA 5–6 und 7–8 an freien Felsen

Gebohrte Routen, die öffentliche Quellen nennen (aus [klettergebiete.md](klettergebiete.md), meist kvfl.com 2005 ⚠️; der Kletterführer hat viel mehr):

| Fels | gebohrt UIAA 5–6 | gebohrt UIAA 7–8 | Hinweis |
|---|---|---|---|
| Hangstein + Bärenfalle | 1 (Quark-Sahne-Team 6) | 3 (Leisetreter 7-, Elchtest 7, The Wall II 7) | Balu 6+: Haken k. A., nicht gezählt. Welcher Hangstein: k. A. ⚠️ |
| Lauchagrund – Teufelsgrat | 0 | 1 (Sympathy for the Devil 7-, 4 Bohrlaschen) | an welcher Wand: k. A. ⚠️ |
| Lauchagrund – Aschenbergstein | 2 (Links der Roten 5/6-, Hexenjagd 6) ⚠️ Haken k. A. | 2 (Sensia 100 7-, Kopfschuss 8-) ⚠️ | in der Quelle als gebohrte Routen gelistet, teils ohne Hakenangabe |
| Lauchagrund – Habichtskopf | k. A. | k. A. | |
| Felsen am Hülloch | 0 | 5 (6a+ bis 6c+, ≈ UIAA 7- bis 8-) ⚠️ | „Sport“ laut thetopo, Haken k. A.; umgerechnet |
| Meisenstein | (3 Routen 5 bis 6-, Haken k. A.) | (2 Routen 7- und 8, Haken k. A.) | nicht gezählt |
| Falkenstein, Treppenstein, Wartburg | k. A. | k. A. | |

Je Zeitraum der Matrix (Stand 12/2026; vorsichtig gezählt: Routen, deren Teil oder Wand unbekannt ist, fallen weg, solange ein Teil des Felsens gesperrt ist ⚠️):
- **I (bis 14.6., darin A, B, C):** ohne Hangstein und Teufelsgrat: **2 Routen 5–6, 7 Routen 7–8** ⚠️; liegen die Hangstein-Routen nicht am Nordöstlichen Hangstein, 3 / 10.
- **II (18.–28.6.) und III (2.–12.7.):** Hangstein ganz frei, Teufelsgrat noch nicht: **3 Routen 5–6, 10 Routen 7–8** ⚠️.
- **IV (16.7.–2.8.) und V (ab 6.8., darin D, E):** alle oben gezählten: **3 Routen 5–6, 11 Routen 7–8** ⚠️.

Diese Zahlen sind nur das, was öffentlich auffindbar ist — für die echte Auswahl zählt der gedruckte Führer.

## 7. Alle Wochenenden Mai bis Oktober 2027 (Fr–Mo)

Modell aus [ADR 0008](../adrs/0008-weekend-fri-to-mon-with-workation-no-inquiries.md): Fr und Mo Workation an der Base, Sa und So volle
Klettertage, Feiertag am Fr oder Mo = dritter voller Klettertag. Gezählt sind alle 27 Wochenenden, deren Samstag im Mai bis Oktober 2027
liegt; Wochentage mit Python `datetime` nachgerechnet. A–E = die bisherigen Kandidaten (Abschnitt 1.1).

- **Feierabend-Klettern:** Sonnenuntergang Fr / Mo (eigene Rechnung, an Abschnitt 4 geprüft ⚠️) und Licht von 17 Uhr bis
  Sonnenuntergang, auf ¼ h gerundet. Davon gehen ca. 30–35 min Fahrt plus Zustieg ab.
- **Ferien:** Abschnitt 2 (KMK). TH = Thüringen.
- **Felsen:** die 11 Zeilen der Matrix in Abschnitt 5, als frei · gesperrt · unklar (Stand 12/2026, neu gerechnet in Idee 0023).
  Gesperrt: bis 14.6. Nordöstlicher Hangstein, Meisenstein (mittlerer Teil), Habichtskopf, Teufelsgrat (NO-Wand); bis 30.6. ohne den
  Hangstein; bis 15.7. Habichtskopf und Teufelsgrat; bis 31.7. nur Habichtskopf; danach keiner. Unklar: keiner — Schilder am Fels gehen vor.
- **Klima** je Monat: Abschnitt 3 (Mai 12,8 °C · Juni 16,0 · Juli 18,1 · Aug. 17,7 · Sept. 13,5 · Okt. 8,9 °C, Eisenach).
- **Gesamteindruck:** eigene Einschätzung aus Sperrlage, Licht, Klima und Ferien ⚠️ — nichts davon ist entschieden.

| # | Datum (Fr–Mo) | volle Klettertage | Feierabend-Klettern Fr / Mo: Sonnenuntergang → Licht ab 17 Uhr ⚠️ | Ferien NRW / Thüringen | Felsen (von 11) frei · gesperrt · unklar | Gesamteindruck [Vorschlag] ⚠️ |
|---|---|---|---|---|---|---|
| 1 | Fr 30.4. – Mo 3.5. | 2 · Sa 1.5. Feiertag (kein Zusatztag) | SU 20:37 / 20:41 → ca. 3½ h / 3¾ h | – | 7 · **4** · 0 | mittel — früh in der Brutzeit |
| 2 | A Fr 7.5. – Mo 10.5. | 2 · Do 6.5. Himmelfahrt davor | SU 20:48 / 20:52 → ca. 3¾ h / 3¾ h | TH: Fr 7.5. schulfrei (Brückentag) | 7 · **4** · 0 | mittel — Brutzeit; Anreise schon am Feiertag Do möglich ⚠️; TH Fr schulfrei → voll |
| 3 | B Fr 14.5. – Mo 17.5. | **3** (Pfingstmontag, beide Länder) | SU 20:58 → ca. 4 h / Mo ist Feiertag | NRW: Di 18.5. schulfrei (danach) | 7 · **4** · 0 | mittel bis gut — 3 Klettertage, aber Brutzeit, bundesweit frei → voll, Stau |
| 4 | Fr 21.5. – Mo 24.5. | 2 | SU 21:09 / 21:13 → ca. 4¼ h / 4¼ h | – | 7 · **4** · 0 | mittel — Brutzeit |
| 5 | C Fr 28.5. – Mo 31.5. | 2 · Do 27.5. Fronleichnam (nur NRW) davor | SU 21:18 / 21:21 → ca. 4¼ h / 4¼ h | – | 7 · **4** · 0 | mittel — Brutzeit; Anreise schon am Feiertag Do möglich (NRW) ⚠️; TH Werktag → Fr ruhiger |
| 6 | Fr 4.6. – Mo 7.6. | 2 | SU 21:25 / 21:28 → ca. 4½ h / 4½ h | – | 7 · **4** · 0 | mittel bis gut — Juni 16,0 °C, viel Licht; noch Brutzeit |
| 7 | Fr 11.6. – Mo 14.6. | 2 | SU 21:32 / 21:33 → ca. 4½ h / 4½ h | – | 7 · **4** · 0 | mittel bis gut (wie 4.–7.6.) |
| 8 | Fr 18.6. – Mo 21.6. | 2 | SU 21:35 / 21:36 → ca. 4½ h / 4½ h | – | 8 · **3** · 0 | mittel bis gut — wie 4.–7.6., der Nordöstliche Hangstein ist ab 16.6. frei |
| 9 | Fr 25.6. – Mo 28.6. | 2 | SU 21:37 / 21:37 → ca. 4½ h / 4½ h | – | 8 · **3** · 0 | **gut** — längstes Licht, keine Ferien; Hangstein ganz frei, gesperrt noch Habichtskopf, Teufelsgrat-Nordostwand, Meisenstein-Mitte (bis 30.6.) |
| 10 | Fr 2.7. – Mo 5.7. | 2 | SU 21:36 / 21:35 → ca. 4½ h / 4½ h | – | 9 · **2** · 0 | mittel bis gut — Juli 18,1 °C, nassester Monat (82 mm); Habichtskopf und Teufelsgrat-Nordostwand gesperrt |
| 11 | Fr 9.7. – Mo 12.7. | 2 | SU 21:33 / 21:31 → ca. 4½ h / 4½ h | TH: Sommerferien (ab Sa 10.7.) | 9 · **2** · 0 | mittel — TH-Ferien beginnen |
| 12 | Fr 16.7. – Mo 19.7. | 2 | SU 21:27 / 21:24 → ca. 4½ h / 4½ h | NRW + TH: Sommerferien | 10 · **1** · 0 | mittel — Ferien beider Länder → voll, Stau |
| 13 | Fr 23.7. – Mo 26.7. | 2 | SU 21:20 / 21:16 → ca. 4¼ h / 4¼ h | NRW + TH: Sommerferien | 10 · **1** · 0 | mittel (wie 16.–19.7.) |
| 14 | Fr 30.7. – Mo 2.8. | 2 | SU 21:10 / 21:05 → ca. 4¼ h / 4 h | NRW + TH: Sommerferien | 10 · **1** · 0 (Habichtskopf gesperrt bis Sa 31.7.) | mittel (wie 16.–19.7.) |
| 15 | Fr 6.8. – Mo 9.8. | 2 | SU 20:59 / 20:53 → ca. 4 h / 4 h | NRW + TH: Sommerferien | 11 · 0 · 0 | mittel — Ferien beider Länder; Uhu andernorts bis 15.8. ⚠️ |
| 16 | Fr 13.8. – Mo 16.8. | 2 | SU 20:46 / 20:40 → ca. 3¾ h / 3¾ h | NRW + TH: Sommerferien | 11 · 0 · 0 | mittel (wie 6.–9.8.) |
| 17 | Fr 20.8. – Mo 23.8. | 2 | SU 20:32 / 20:26 → ca. 3½ h / 3½ h | NRW + TH: Sommerferien (TH bis Fr 20.8.) | 11 · 0 · 0 | mittel — Ferien, NRW-Rückreise |
| 18 | Fr 27.8. – Mo 30.8. | 2 | SU 20:18 / 20:11 → ca. 3¼ h / 3¼ h | NRW: Sommerferien (bis 31.8.) | 11 · 0 · 0 | mittel bis gut — nach den Brutzeiten; NRW-Ferienende → Rückreiseverkehr |
| 19 | Fr 3.9. – Mo 6.9. | 2 | SU 20:02 / 19:56 → ca. 3 h / 3 h | – | 11 · 0 · 0 | **gut** — nach den Brutzeiten, keine Ferien, noch ca. 3 h Licht nach 17 Uhr |
| 20 | Fr 10.9. – Mo 13.9. | 2 | SU 19:47 / 19:40 → ca. 2¾ h / 2¾ h | – | 11 · 0 · 0 | **gut** (wie 3.–6.9.) |
| 21 | D Fr 17.9. – Mo 20.9. | 2 (+1 nur wenn der Mo für euch frei ist: Feiertag nur in Thüringen ⚠️) | SU 19:31 / 19:24 → ca. 2½ h / 2½ h | – | 11 · 0 · 0 | gut — Mo Feiertag in TH → Einheimische am Fels |
| 22 | Fr 24.9. – Mo 27.9. | 2 | SU 19:15 / 19:08 → ca. 2¼ h / 2¼ h | – | 11 · 0 · 0 | gut bis mittel — nur noch ca. 2 h Licht nach 17 Uhr |
| 23 | Fr 1.10. – Mo 4.10. | 2 · So 3.10. Feiertag (kein Zusatztag) | SU 18:59 / 18:52 → ca. 2 h / 1¾ h | – | 11 · 0 · 0 | mittel — Oktober 8,9 °C, 98 h Sonne |
| 24 | Fr 8.10. – Mo 11.10. | 2 | SU 18:43 / 18:37 → ca. 1¾ h / 1½ h | TH: Herbstferien | 11 · 0 · 0 | mittel bis schwach — TH-Herbstferien, kühl |
| 25 | Fr 15.10. – Mo 18.10. | 2 | SU 18:28 / 18:22 → ca. 1½ h / 1¼ h | TH: Herbstferien | 11 · 0 · 0 | mittel bis schwach (wie 8.–11.10.) |
| 26 | Fr 22.10. – Mo 25.10. | 2 | SU 18:14 / 18:08 → ca. 1¼ h / 1¼ h | NRW: Herbstferien (ab Sa 23.10.) + TH: Herbstferien (bis Sa 23.10.) | 11 · 0 · 0 | schwach — Herbstferien beider Länder, kühl, kurz |
| 27 | E Fr 29.10. – Mo 1.11. | **3** (Allerheiligen, Mo, nur NRW) | SU 18:00 → ca. 1 h / Mo ist Feiertag | NRW: Herbstferien | 11 · 0 · 0 | schwach bis mittel — 3 Klettertage, aber kalt, dunkel, NRW-Ferien → Stau |

Nach ADR 0007 fallen Wochenenden mit gesperrten wichtigen Felsen nach hinten: Bis 14.6. sind vier Teile gesperrt (darunter der
Nordöstliche Hangstein mit den leichteren Routen), bis 30.6. drei, bis 15.7. zwei (Habichtskopf, Teufelsgrat-Nordostwand), bis 31.7. nur
der Habichtskopf. Ab August ist an unseren Felsen nichts gesperrt (Stand 12/2026). Die übrigen Felsen im Lauchagrund, der Falkenstein und
das Hülloch sind das ganze Jahr frei. Ein Wochenende wird nie wegen eines Felsens empfohlen, der dann gesperrt ist.

## 8. [Vorschlag] Top 3

Neu bewertet nach dem Modell Fr–Mo (Idee 0014) und mit den Sperrzeiten Stand 12/2026 (Idee 0023). **Nichts davon ist entschieden**;
vor der Fahrt Ende April 2027 nachsehen und am Fels die Schilder beachten (Abschnitt 5).
**Reihenfolge unverändert.** Grund: Der September bleibt der einzige Vorschlag ohne jede Sperrung (11 von 11 Zeilen frei); Ende Juni
sind nur noch 3 Teile gesperrt und der Hangstein ist ganz frei, das stützt Platz 2; Pfingsten hat mit 4 gesperrten Teilen die meisten
Sperrungen, aber als einziger Termin im Mai/Juni 3 Klettertage. Neu auffällig ⚠️: Fr 2.–Mo 5.7. (Wochenende 10) hat nur 2 Sperrungen und
keine Ferien — ein möglicher Ausweichtermin zu Platz 2.

1. **[Vorschlag] Fr 3. bis Mo 6. September 2027 (2. Jahreshälfte, Wochenende 19)** — Ausweichtermin Fr 10. bis Mo 13. September.
   Nach allen gefundenen Brutzeiten (auch Habichtskopf bis 31.7.), keine Ferien in NRW und Thüringen, September im Mittel 13,5 °C,
   Fr und Mo noch ca. 3 h Licht nach 17 Uhr. An keinem unserer Felsen eine Sperrung (Stand 12/2026), auch das Hülloch ist frei.
   Nachteil: nur 2 volle Klettertage.
2. **[Vorschlag] Fr 25. bis Mo 28. Juni 2027 (Mai/Juni, Wochenende 9).** Längstes Licht des Jahres (Sonnenuntergang 21:37, ca. 4½ h
   nach 17 Uhr), Juni im Mittel 16,0 °C, noch keine Sommerferien. Der Nordöstliche Hangstein ist ab 16.6. frei. Nachteil: gesperrt
   sind Habichtskopf (bis 31.7.), Teufelsgrat-Nordostwand (bis 15.7.) und der mittlere Teil des Meisensteins (bis 30.6.) — Plan auf die
   übrigen Felsen im Lauchagrund, den Hangstein, die übrigen Teile des Meisensteins und den Falkenstein stützen.
3. **[Vorschlag] B — Fr 14. bis Mo 17. Mai 2027 (Pfingsten, Mai/Juni, Wochenende 3).** Der einzige Termin im Mai/Juni mit **3 vollen
   Klettertagen**, Fr ca. 4 h Licht nach 17 Uhr. Nachteil: 4 Teile gesperrt — wie Platz 2 und dazu der Nordöstliche Hangstein mit den
   leichteren Routen (bis 15.6.); bundesweit frei → volle Felsen und Stau.

Weitere Kandidaten: **D (Fr 17.–Mo 20.9.)** ist gut wie Platz 1, der Mo bringt aber nur dann einen dritten Klettertag, wenn er für euch
frei ist (Feiertag nur in Thüringen). **E (Fr 29.10.–Mo 1.11.)** hat 3 Klettertage, ist aber kalt, kurz und mitten in den NRW-Herbstferien.
**A und C** sind im Modell Fr–Mo normale Wochenenden mit 2 Klettertagen (der Feiertag liegt am Do davor) und mitten in der Brutzeit.
November und Dezember sind für ein geplantes Wochenende draußen nicht geeignet (Abschnitt 3).
