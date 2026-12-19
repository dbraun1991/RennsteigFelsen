# RennsteigFelsen

Langes Kletterwochenende im Thüringer Wald ab Duisburg: Felsen um Eisenach, Lauchagrund, Winterstein
und Tambach-Dietharz im Vergleich, mit Fahrzeiten, Karte und Plan für den Vorstieg.

**Stand:** Recherche. Danach folgt eine statische Seite wie bei Ges-use, über GitHub Pages ([ADR 0006](docs/adrs/0006-static-page-like-ges-use.md)).

## Eckdaten

- **Start:** Duisburg, mit dem Auto.
- **Base:** private Unterkunft bei Eisenach, von dort Tagesausflüge zu den Felsen.
- **Gebiete laut Kletterführer:** um Eisenach, Lauchagrund, Winterstein, Tambach-Dietharz.
- **Gruppe:** erst mal 4 Personen ([ADR 0007](docs/adrs/0007-grades-like-ges-use-closures-are-binding.md)).
- **Klettern:** Sportklettern im Vorstieg, gebohrte Routen, UIAA 5–6, an starken Tagen 7–8.
- **Sperrungen:** Felsen, die gesperrt sind (z. B. Brutzeiten), werden nicht eingeplant.
- **Termin:** offen, Mai/Juni oder 2. Jahreshälfte 2027.
- **Kletterführer:** „SteinReich Nordteil 1“ (Thüringen), gedruckt. Die Recherche verweist darauf,
  übernimmt aber keine Topos oder Routenlisten daraus.

## Aufbau

```
README.md, AGENTS.md, CLAUDE.md — Überblick, Regeln für Agenten
docs/ideas/                     — Ideen-Backlog
docs/recherche/                 — Recherche-Ergebnisse
docs/adrs/                      — Entscheidungen (englisch)
```

## Ansehen

```sh
cd ~/code/devland/RennsteigFelsen
./start.sh        # startet http://localhost:8769 und öffnet die Seite
```

Live: https://dbraun1991.github.io/RennsteigFelsen/

`start.sh` startet einen lokalen Webserver (Port 8769), weil die Kartenkacheln (Karte ab [Idee 0007](docs/ideas/0007-karte-leaflet-base-und-felsen.md)) beim direkten
Öffnen der Datei nicht laden ([ADR 0006](docs/adrs/0006-static-page-like-ges-use.md)). Beenden mit Strg+C.

## Veröffentlichen (GitHub Pages)

**Live:** https://dbraun1991.github.io/RennsteigFelsen/ (erst erreichbar, wenn die Seite aus
[Idee 0004](docs/ideas/0004-seite.md) samt Workflow gepusht ist).

Einmalig im Repo auf GitHub:

1. **Settings → Pages → Source: GitHub Actions** (erledigt).
2. **Link auf der Repo-Startseite hinterlegen:** auf der Startseite rechts bei **About** das Zahnrad
   anklicken, **„Use your GitHub Pages website“** anhaken (trägt die URL oben als Website ein),
   **Save changes**.

Danach veröffentlicht jeder Push auf `main` die Seite (`.github/workflows/deploy-pages.yml`, [ADR 0006](docs/adrs/0006-static-page-like-ges-use.md)).
Pushen machst du, Runner und Hauptsitzung committen nur.

## Lizenz

Code: MIT, siehe [LICENSE](LICENSE).

## Ideen und Runner

Neue Ideen landen als nummerierte Dateien in [docs/ideas/](docs/ideas/README.md). Eine zweite
Claude-Code-Sitzung, der **Runner**, setzt Ideen mit Status `Agent Ready` nacheinander um, die mit dem
höchsten Value zuerst ([ADR 0001](docs/adrs/0001-idea-backlog-with-runner-agent.md)):

```sh
cd ~/code/devland/RennsteigFelsen
claude
> /runner            # ein Lauf
> /loop 2h /runner   # über Nacht alle zwei Stunden
```

- Die Hauptsitzung (das normale Gespräch) legt Ideen ab, schreibt Akzeptanzkriterien, vergibt Value
  und `Agent Ready`, fragt bei Unklarem und schreibt selbst keinen Code
  ([ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md)).
- Der Runner entscheidet nichts und schreibt keine ADRs; bei offenen Fragen setzt er `Klärung nötig`.
  Er beginnt eine neue Idee nur, solange die Auslastung unter 80 % (5 h) und 60 % (Woche) liegt.
  Unter 50 % (5 h) setzt er bis zu drei Ideen ohne gemeinsame Dateien gleichzeitig über Sub-Agents um;
  zwei Runner auf einmal verhindert die Sperre `.runner/lock` ([ADR 0003](docs/adrs/0003-runner-parallel-waves-and-lock.md)).
- Jede umgesetzte Idee wird ein eigener git-Commit; **pushen machst du.**
- Protokoll: [docs/ideas/RUNNER.md](docs/ideas/RUNNER.md) (in allen devland-Projekten gleich).
