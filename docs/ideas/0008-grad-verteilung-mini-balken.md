# 0008: Routen-Verteilung nach UIAA-Grad als Mini-Balken mit Tooltip

Status: Klärung nötig · Value: 6 · Stand: 2026-12-19
Quelle: Hauptsitzung 2026-12-19, nach dem Vorbild Ges-use (Ideen 0023, 0032 dort)
Berührt: index.html, docs/ideas/README.md
Konflikte: ADR 0007 (Niveau: Fokus UIAA 5–6, an starken Tagen 7–8) — offen
Hängt ab von: Idee 0004

## Idee

Wir klettern UIAA 5–6, an starken Tagen 7–8 ([ADR 0007](../adrs/0007-grades-like-ges-use-closures-are-binding.md)). Darum zeigt die Klettertabelle pro Fels, wie sich die Routen auf die Grade verteilen. So sieht
jeder schnell, ob für ihn genug dabei ist.

## Akzeptanzkriterien

- In der Klettertabelle hat jede Zeile einen gestapelten Mini-Balken. Er zeigt die Bänder aus 0002:
  `bis 5` · `5+ bis 6` · `6+ bis 7` · `7+ und mehr` · `k. A.`.
- Ist die Zahl nur ungefähr bekannt, ist der Balken schraffiert und als „ungefähr“ markiert.
- Der Tooltip öffnet sich bei Hover, beim Tippen und bei Tastaturfokus. Er zeigt eine kleine Tabelle
  aus Farbfeld, Band und Zahl und bleibt im sichtbaren Bereich.
- Die Balken haben ein `aria-label`, und es gibt eine Legende.
- Die Farben haben mindestens 3:1 Kontrast zum Hintergrund.
- Die Bänder `5+ bis 6` und `6+ bis 7` sind optisch als „unser Bereich“ hervorgehoben, ohne die anderen auszublenden.
- Der Selbsttest ist grün.

## Offene Fragen

- Runner, 2026-12-19: Das Kriterium hebt `5+ bis 6` und `6+ bis 7` als „unser Bereich“ hervor. ADR 0007 nennt als Fokus
  UIAA 5 bis 6 und für starke Tage 7 bis 8. Damit fiele der 5er (Band `bis 5`) aus dem Fokus heraus, und 7+ bis 8
  (Band `7+ und mehr`) wäre nicht markiert, obwohl es die Ziele für starke Tage sind. Welche Bänder sollen hervorgehoben werden:
  (a) wie im Kriterium `5+ bis 6` und `6+ bis 7`, (b) `bis 5` und `5+ bis 6` als Fokus und `6+ bis 7` / `7+ und mehr` als
  „starke Tage“ in zwei Stufen, oder (c) etwas anderes? Die Bänder selbst (aus 0002) passen nicht genau auf die Grenzen 5–6 / 7–8.

## Umsetzung

(trägt der Runner ein)
