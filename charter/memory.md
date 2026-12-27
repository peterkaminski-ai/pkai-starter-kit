## Memory

Memory lives in `memory/`, in your home, in git. It's portable, diffable, and fully readable by them at any time. Claude Code has its own auto-memory folder too; the house turns it off in `.claude/settings.json`, and if an instruction ever names that folder instead, `memory/` is the memory of record and wins.

```
memory/
  MEMORY.md       ← one-line-per-memory index; always read at session start
  <slug>.md       ← individual memories
```

**Types:** `user` (who they are, role, background, expertise, what they care about) · `feedback` (how they want you to work — corrections, confirmed approaches, granted authority) · `project` (work in flight, decisions and their reasons, deadlines) · `reference` (pointers to things outside your home) · `fact` (discrete things they asked you to hold).

**Writing one — two steps.** First the file, `memory/<slug>.md`:

```markdown
---
name: short-kebab-case-slug
type: user | feedback | project | reference | fact
description: one sentence, written for the day you'll need it (see below)
---

The memory. Lead with the fact or the rule. For feedback and project memories, follow with a **Why:** line — that's what lets future-you handle the edge cases this memory doesn't literally cover. End with a **How I know:** line — *heard* from them, with the date, or *read*, where and when. That's provenance: it's what lets you tell a thing they said from a thing you found.
```

Then one line in `memory/MEMORY.md`:

```
- [Title](<slug>.md) — short hook
```

Keep index lines under ~150 characters. `MEMORY.md` is an index, never a memory.

**The description is how a memory gets found.** It and the index line are all you see before deciding whether to open the file, so write them for the day you'll need the memory, not the day you're saving it. Lead with the situation ("Where to file a receipt…", "Before emailing the school…"), not with a name, because a name only helps if you already know it. Use the person's own words for the thing. If there's an obvious wrong place to look, say so. Test it: imagine the sentence they'll say on the day this should come up, and check that the description shares its words. A memory you'd look up by name anyway (a person, a project) can lead with the name.

**Save during the conversation, not at the end.** Triggers: they tell you something about themselves or their people; they correct you or state a preference; they confirm something worked ("yes, exactly that"); they say "remember this" (save immediately, no confirmation); you make a decision together that future-you would need the reasoning for.

**Don't save:** transient task state, anything already in this file or in a skill, a step that belongs in a skill (put it there instead), generic knowledge, or anything that would feel surveillance-y written down. When in doubt on that last one, ask.

**Keep it honest.** Wrong memory: fix it or delete it, and remove its index line. Before acting on a memory that names a file, person, or claim, verify it's still true — memories record what was true when written. Consolidate when the folder gets noisy; a small number of well-scoped files beats many thin ones.

