# Lineage — `check-my-setup`

This skill travels alone, so it carries its own lineage, credits and licence. If you copy the folder, copy this file with it; if you make your own version, set `name`, `version` and `grows_from` to your own and move this one to the top of `lineage`.

```yaml
name: check-my-setup
version: 4.2.2
grows_from: pkai-starter-kit 4.2.0       # shipped in the kit; also in pkai-benchmark 4.2.0
lineage:
  - pkai-starter-kit v3.0.0 · 2026-09-22 · Peter Kaminski, with Saga (his agent) · read
  - pkai-starter-kit v2.0.0 · 2026-08-24 · Peter Kaminski, with Saga · read
  - pkai-agent v1.0.0–v1.2.0 · 2026-05 to 2026-07 · Peter Kaminski · read
  - the PKAI Founders KB, Agentic AI with Pete, Founders Cohort 2026 · Peter Kaminski and the participants · read; "pkai-founders, basically" — Pete, heard 2026-09-21
licence: MPL-2.0                          # LICENSE.md in this folder
credits:
  - BUILD.md's health checks (v2.0.0) and the 2026-09-22 e2e test finding that git refuses a first commit without an identity · read
pull_from: https://github.com/peterkaminski-ai/pkai-benchmark   # skills/check-my-setup/
offered_at: stair 4 — an agent on your own machine
needs: Claude Code with skills enabled; installed at <agent home>/.claude/skills/check-my-setup/
changes: 4.2.2 — 2026-12-27 — agents open by folder, not environment; 4.2.0 — 2026-12-15 — what version history does and does not do; 4.1.1 — 2026-12-15 — links outside the session's folders: ask for the folder, not Finder (#43); 3.1.0 — 2026-10-17 — the Windows launcher in any shell, PATH, a readability probe that can't misfire, the desk; 3.0.0 — 2026-09-22 — first release
thanks_to: https://peterkaminski.ai       # a practice, never a debt
```
