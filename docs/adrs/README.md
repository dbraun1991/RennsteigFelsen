# Architecture Decision Records (ADRs)

Hier stehen die wichtigen Entscheidungen des Projekts: Kontext, Entscheidung und Konsequenzen.
Die ADRs selbst sind auf Englisch geschrieben.
Eine akzeptierte ADR wird nicht umgeschrieben. Ändert sich etwas, entsteht eine neue ADR, und die
alte bekommt den Status „Superseded by NNNN“.

Format: `NNNN-kurzer-titel.md` mit Status, Context, Decision, Consequences.

| Nr. | Titel | Status |
|-----|-------|--------|
| [0001](0001-idea-backlog-with-runner-agent.md) | Ideen-Backlog mit Runner-Agent (`/runner`) | Accepted |
| [0002](0002-main-session-directs-the-backlog.md) | Hauptsitzung führt den Backlog (Value, Kriterien), schreibt keinen Code | Accepted |
| [0003](0003-runner-parallel-waves-and-lock.md) | Runner may run parallel waves of sub-agents; one runner at a time (lock) | Accepted |
| [0004](0004-project-home-github-repo-rennsteigfelsen.md) | Projekt-Heimat: öffentliches GitHub-Repo `RennsteigFelsen` | Accepted |
| [0005](0005-group-of-four-sport-climbing-date-open.md) | Planung für 4 Personen, nur Sportklettern (gebohrt), Termin offen | Superseded by 0007 |
| [0006](0006-static-page-like-ges-use.md) | Statische Seite wie Ges-use: eine index.html, Leaflet lokal, GitHub Pages | Accepted |
| [0007](0007-grades-like-ges-use-closures-are-binding.md) | Niveau wie Gesäuse (UIAA 5–6, teils 7–8); Sperrungen (Brutzeiten) sind verbindlich | Accepted |
| [0008](0008-weekend-fri-to-mon-with-workation-no-inquiries.md) | Wochenende Fr–Mo, Fr und Mo als Workation; keine Anfragen an Behörden | Accepted |
| [0009](0009-guide-page-15-is-the-closure-source.md) | Neuer Kletterführer S. 15 ist Hauptquelle für Zonen und Sperrungen; Foto bleibt lokal | Superseded by 0010 |
| [0010](0010-closure-data-without-guide-reference.md) | Sperrdaten aus dem Führer, aber ohne Verweis auf den Führer veröffentlicht | Accepted |
