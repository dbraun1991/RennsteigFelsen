# ADR 0006: Static page like Ges-use (single index.html, vendored Leaflet, GitHub Pages)

Status: Accepted · Date: 2026-12-19

## Context
ADR 0004 left the page technology open (single HTML file like ChristmasMarket, or Vite like
FlussabwaertsOffenburg). User, 2026-12-19: „erstelle aufgaben für den runner. orientiere dich am
gesäuse-ordner.“ Ges-use is a static `index.html` with inline CSS/JS, Leaflet 1.9.4 copied into
`vendor/` (its ADR 0005), a `start.sh` local server and a GitHub Actions workflow that publishes the
static files. GitHub Actions is enabled for this repo (user, 2026-12-19).

## Decision
- The page is one static `index.html`, HTML, CSS and JS inline, no build step, no framework.
- The only library is **Leaflet 1.9.4**, copied into `vendor/leaflet-1.9.4/` with its license file
  (from Ges-use's copy), no CDN. Tiles stay live from `tile.openstreetmap.org` with visible attribution.
- `start.sh` starts a local server (port **8769**; 8765, 8767 and 8768 are taken in devland) so map
  tiles load (they need a Referer, `file://` sends none).
- `.github/workflows/deploy-pages.yml` copies `index.html`, `vendor/` and any asset folders into
  `_site/` and deploys it on push to `main`. Expected URL: https://dbraun1991.github.io/RennsteigFelsen/
- The drive-distance picture is an inline SVG route strip in the manner of ChristmasMarket; look and
  colours are the project's own (not copied from ChristmasMarket or Ges-use).
- Self-test for page ideas: `test -s index.html && python3 -c "import html.parser,sys; html.parser.HTMLParser().feed(open('index.html').read())"`.

## Consequences
- No `npm`, no `node_modules/`; the page also works opened from `_site/` or a USB stick (map tiles excepted).
- Updating Leaflet is a manual copy of a pinned version.
