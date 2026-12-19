# ADR 0004: Project home is the public GitHub repo `RennsteigFelsen`

Status: Accepted · Date: 2026-12-19

## Context
The user wants a page for a long climbing weekend in the Thuringian Forest, starting from Duisburg,
with driving distance shown as a picture like ChristmasMarket. They created
`dbraun1991/RennsteigFelsen` (initial commit with README and MIT LICENSE) and gave the URL on
2026-12-19. FlussabwaertsOffenburg (its ADR 0007) and Ges-use went the same way.

## Decision
- `~/code/devland/RennsteigFelsen` (clone of the repo) is the project home, set up from `_vorlage`.
- The page will be published with GitHub Pages. How it is built (single HTML file like
  ChristmasMarket or Vite like FlussabwaertsOffenburg) is decided later, in its own ADR.
- Sessions and the runner commit early and in small steps and **never push**: pushing is the user's action.

## Consequences
- The repo is public: no private data. No e-mail, phone numbers or home paths outside
  `.claude/settings.json`; the base near Eisenach is named as a role, never with the people or the
  address behind it.
- The printed climbing guide is copyrighted: research refers to it but does not copy topos or route lists.
- The user enables Settings → Pages → Source: GitHub Actions once a deploy workflow exists.
