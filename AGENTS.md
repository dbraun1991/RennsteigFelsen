# AGENTS.md

Guidance for AI coding agents (and humans) working in this folder. For humans there is
[README.md](README.md); the reasons behind decisions are in [docs/adrs](docs/adrs/README.md).

## What this is

Planning for a long climbing weekend in the Thuringian Forest (north side, along the Rennsteig), starting from Duisburg. A group of four (two ropes) does sport climbing on lead, bolted routes only, UIAA 5–6 and some 7–8; date open: May/June or second half of 2027; closed crags (nesting seasons) are never planned ([ADR 0007](docs/adrs/0007-grades-like-ges-use-closures-are-binding.md), supersedes 0005; the page does not say "no trad" explicitly). The base is a private place to stay near Eisenach; candidate crags are around Eisenach, Lauchagrund, Winterstein and Tambach-Dietharz. Source of truth for the crags is the user's printed climbing guide; research uses public sources and only *refers* to the guide (no copying of topos or route lists). Output: German research and ideas in `docs/`, a static page like Ges-use ([ADR 0006](docs/adrs/0006-static-page-like-ges-use.md)) that compares the crags and shows driving distance and time as a picture, like ChristmasMarket's route strip ([idea 0003](docs/ideas/0003-anfahrt-km-und-zeit-als-bild.md)). Repo: `dbraun1991/RennsteigFelsen` (public), project home per [ADR 0004](docs/adrs/0004-project-home-github-repo-rennsteigfelsen.md). Public repo: page, research, README and this file name roles (climbers, base), never the people behind the base or their address.

## Structure

```
README.md            — German overview: what it is, how to start, how to use
LICENSE              — MIT (code)
AGENTS.md            — this file
CLAUDE.md            — imports this file, so every Claude Code session here reads it
index.html           — the page: static, HTML/CSS/JS inline, no build (ADR 0006)
favicon.svg          — page icon
vendor/leaflet-1.9.4/ — Leaflet 1.9.4 with its LICENSE, copied from Ges-use, no CDN (ADR 0006)
start.sh             — local server on port 8769 (map tiles need a Referer)
.github/workflows/deploy-pages.yml — publishes index.html, favicon.svg, vendor/ (and img/) to GitHub Pages on push to main
docs/ideas/          — German idea backlog: NNNN-kebab.md, README.md = backlog + template,
                       RUNNER.md = runner protocol (same in every project)
docs/recherche/      — German research results
docs/adrs/           — decision records, English (immutable once accepted)
.claude/commands/runner.md — the /runner command
.claude/statusline.py      — status line; writes .runner/limits.json for the usage check
.runner/             — runner state (limits.json, backup/NNNN/), gitignored
```

## Conventions to preserve

- **Ideas vs. decisions.** Ideas live in `docs/ideas/` and may be rewritten freely. As soon as
  something is *decided*, record it as an ADR in `docs/adrs/` and link it from the idea.
- **ADRs are immutable once Accepted.** To change a decision, write a new ADR that supersedes the
  old one, set the old one's status to "Superseded by NNNN", and update `docs/adrs/README.md`.
- **Numbering**: ADRs and ideas are `NNNN-kebab-case.md`, four digits, separate ranges, next free
  number, never renumbered.
- **Code ↔ ADR coupling:** where code implements a decision, its comment says `ADR NNNN: <why>`.
- **Don't invent the idea.** Fill gaps with explicit open questions, mark own additions as
  **[Vorschlag]**.
- Idea files are German; this file and ADRs are English.

## Idea backlog and the runner agent

Ideas in `docs/ideas/` form a backlog that a separate **runner** session (second terminal,
`/runner`) implements ([ADR 0001](docs/adrs/0001-idea-backlog-with-runner-agent.md)). Full protocol: [docs/ideas/RUNNER.md](docs/ideas/RUNNER.md) — identical in every
project, master copy in `~/code/devland/_vorlage/`. In short:

- Each idea file has a header: `Status`, `Value` (0–10), `Quelle`, `Berührt`, `Konflikte`,
  `Hängt ab von`, and sections Idee / Akzeptanzkriterien / Offene Fragen / Umsetzung (German).
- `Value` and `Agent Ready` are set by the user or by the main session ([ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md): once criteria are
  complete and no question is open; otherwise it asks). The runner never sets them.
- The runner takes `Agent Ready` ideas by highest Value (tie: lower number), one after another (below 50 % 5-h usage also in parallel waves of up to 3 sub-agents with disjoint files, [ADR 0003](docs/adrs/0003-runner-parallel-waves-and-lock.md); only one runner at a time via `.runner/lock`), only while usage is below 80 % (5 h) and 60 % (week). It sets `Klärung nötig` instead
  of deciding, never writes ADRs, and rolls back + aborts the run when the self-test is red.
- **Main session** (conversation) is the **director, not a coder** ([ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md)): file and split ideas,
  write acceptance criteria, set Value / Agent Ready, ask when unclear, write ADRs on the user's
  decision. It never changes code or tests — only the runner implements. Do not edit files listed in
  `Berührt` of an idea that is `In Arbeit`.

### Runner settings

Read by `docs/ideas/RUNNER.md`. Keep them current.

| Setting | Value |
|---|---|
| ADR folder | `docs/adrs/` |
| Project ADRs | project home in this repo: [ADR 0004](docs/adrs/0004-project-home-github-repo-rennsteigfelsen.md), group/style/grades/date/closures: [ADR 0007](docs/adrs/0007-grades-like-ges-use-closures-are-binding.md) (supersedes 0005), static page like Ges-use: [ADR 0006](docs/adrs/0006-static-page-like-ges-use.md) |
| Backlog ADRs | runner: [ADR 0001](docs/adrs/0001-idea-backlog-with-runner-agent.md), director: [ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md), parallel waves + lock: [ADR 0003](docs/adrs/0003-runner-parallel-waves-and-lock.md) |
| Safety net | git, branch `main`, remote `origin` (GitHub, public): the runner commits each finished idea (`Idee NNNN: …`), early and in small steps, **never pushes** (pushing is the user's action) and never changes branches. No private data in the repo (ADR 0004). |
| Self-test | research ideas: none, check links in changed files · page ideas: `test -s index.html && python3 -c "import html.parser,sys; html.parser.HTMLParser().feed(open('index.html').read())"` (ADR 0006) |

Files: `.claude/commands/runner.md` (`/runner`), `.claude/statusline.py` + `.claude/settings.json`
(status line, writes `.runner/limits.json`), `.runner/` (usage + per-idea backup),
`CLAUDE.md` (imports this file).
