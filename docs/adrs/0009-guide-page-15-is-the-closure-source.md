# ADR 0009: The new climbing guide (p. 15) is the primary source for zones and closures

Status: Superseded by 0010 · Date: 2026-12-19

## Context
Public closure lists for Thuringia were unreachable (idea 0011); most crags stood at "unklar", and
the only crag-level sources were old blog posts (2007–2013). ADR 0008 already named the printed guide
as a source. On 2026-12-19 the user put a photo of page 15 („Naturschutz und Kletterregeln“) of the
recently published guide „SteinReich Nordteil 1“ into `docs/naturschutz-zeiten.jpeg`: „bitte als
grundlage für naturschutz nutzen .. direkt aus dem frischen führer“. The page lists Zone 1 (climbing
banned all year), time-limited bans with dates, Zone 2 (climbing allowed, no new routes), and says
that every crag not named is Zone 3 until further zoning, and that further time-limited closures are
usually signposted at the crag.

## Decision
- Page 15 of the guide is the **primary source** for zones and closures. Where older web sources
  disagree (e.g. a 2011 owner ban), the guide wins; the older source is kept as a note.
- A crag that the page does not name is **Zone 3 → `frei`** (source: guide p. 15), always with the
  note that additional seasonal closures may be signposted at the crag and that the 2027 status is
  checked again at the end of April 2027 (ADR 0008).
- Only the **facts** are transcribed (crag names, zone, closure dates) and cited as
  „SteinReich Nordteil 1, S. 15“. The photo itself is copyrighted and stays **out of the repo**
  (`.gitignore`); no other content of the guide is copied. The contact person's name and e-mail on
  that page are not transcribed; the page says „Naturschutzbeauftragter des DAV-Landesverbands
  Thüringen“ instead.

## Consequences
- The closure column, the date matrix and the top 3 are recalculated; many "unklar" become "frei".
- Further photos of guide pages go to `docs/fuehrer-*.jpg(e)` (ignored) and are used the same way.
