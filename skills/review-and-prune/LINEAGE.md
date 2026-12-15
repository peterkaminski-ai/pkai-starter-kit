# Lineage — `review-and-prune`

This skill travels alone, so it carries its own lineage, credits and licence. If you copy the folder, copy this file with it; if you make your own version, set `name`, `version` and `grows_from` to your own and move this one to the top of `lineage`.

```yaml
name: review-and-prune
version: 4.2.0
grows_from: pkai-starter-kit 4.2.0       # shipped in the kit; also in pkai-benchmark 4.2.0
lineage:
  - pkai-starter-kit v3.0.0 · 2026-09-22 · Peter Kaminski, with Saga (his agent) · read
  - pkai-starter-kit v2.0.0 · 2026-08-24 · Peter Kaminski, with Saga · read
  - pkai-agent v1.0.0–v1.2.0 · 2026-05 to 2026-07 · Peter Kaminski · read
  - the PKAI Founders KB, Agentic AI with Pete, Founders Cohort 2026 · Peter Kaminski and the participants · read; "pkai-founders, basically" — Pete, heard 2026-09-21
licence: MPL-2.0                          # LICENSE.md in this folder
credits:
  - the review rhythm and the promotion rule ('was I re-applying this near-every session regardless of context?') as worked out live in the PKAI Dyad Jams of 2026-09-18 by the houses present, and the harness > charter > memory > conversation layering from the same day · heard, then read
pull_from: https://github.com/peterkaminski-ai/pkai-benchmark   # skills/review-and-prune/
offered_at: stair 6 — a house with history
needs: Claude Code with skills enabled; installed at <agent home>/.claude/skills/review-and-prune/
changes: 4.2.0 — 2026-12-15 — the description pass, a review date, and promotion into a skill (#33; Christopher Allen, #16); 3.1.0 — 2026-10-17 — the lineage field sits_on renamed grows_from; 3.0.0 — 2026-09-22 — first release
thanks_to: https://peterkaminski.ai       # a practice, never a debt
```
