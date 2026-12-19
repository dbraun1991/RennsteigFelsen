# ADR 0010: Closure data from the guide, but published without referring to the guide

Status: Accepted · Date: 2026-12-19 · Supersedes [ADR 0009](0009-guide-page-15-is-the-closure-source.md)

## Context
ADR 0009 made page 15 of the new climbing guide the primary source for zones and closures and had
it cited as „SteinReich Nordteil 1, S. 15“. User, 2026-12-19: „ich würde bei den naturschutz-zeiten
aber nicht auf den führer verweisen, weil die seite semi öffentlich im netz steht. Nur für freunde
aber kein sichtschutz (passwort)“. Page and repo are both reachable by anyone with the link.

## Decision
Everything from ADR 0009 stays (the guide page is the primary source and wins over older web
sources; unnamed crags are Zone 3 → `frei`; the photo stays out of the repo; no names or e-mail of
the contact person), except the citation:
- **Page and research files do not refer to the guide for closures**: no title, no page number, no
  „laut Kletterführer“ next to zones or closure dates.
- On the page the closure data carry only a date stamp and the check hint, e.g. „Stand Dezember 2026.
  Weitere Sperrungen sind am Fels ausgeschildert; vor der Fahrt (Ende April 2027) prüfen.“
- In `docs/recherche/` the source column says „Stand 12/2026, vom Nutzer übermittelt“.
- Web sources that agree may still be linked as usual.
- The general mention of the guide elsewhere (README, page section on guides) is not affected.

## Consequences
- Idea 0023 is adjusted before implementation. Existing mentions of the guide as the source of
  closures, if any, are removed in the same step.
- The decision trail (ADR 0009, idea 0023) still names the guide internally; that is the record, not
  a citation on the page.
