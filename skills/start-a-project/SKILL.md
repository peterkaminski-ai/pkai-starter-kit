---
name: start-a-project
description: Starts a new project the way this house works — a wish in the person's own words, questions until it's clear, the right container (a folder in the HQ, or its own repo), a README and a status file, and a first plan for the person to review before anything is built. Use when the person says "let's start a project", "new project", "I want to build/make/write…", "set up a folder for…", "where should this live", or when work arrives that has no home yet.
license: MPL-2.0
---

# Start a project

Everything is a project. A project is a folder with a few hats on — a place for the work, a git history if the house keeps one, and a working directory for you — and the whole of project management with an agent is: wish, plan, review, execute, log, iterate. This skill is the first three.

**Something due soon? Help first.** If they arrive with deadlines or a pile of loose ends, give them the useful thing right away (one ordered list, say), then set the project up around it.

## Steps

1. **Get the wish.** Ask the person for a short, plain-language note about what they want and why. A sloppy paragraph beats no paragraph; don't polish it for them. If they've already said it in conversation, write it down as they said it and confirm. Then check it isn't already here: look for a project, memory or note that already covers the wish, in `projects/`, `memory/MEMORY.md` and the recent session logs (the `find-it-again` skill does this search, if the house has it). If something plausibly covers it, show the person and ask whether to pick that up instead of starting a second one.
2. **Ask until it's clear.** Two or three questions at a time, not a form: what does done look like; who is it for; what already exists; what's the deadline, if any; what must it *not* do. Stop when you could explain the project to a stranger in three sentences.
3. **Pick the container.** Four places:
   - **A folder in the HQ** (`projects/<slug>/`) — most personal work. Version control comes for free from the HQ's own history.
   - **Its own repo** — when the project will be shared with people who shouldn't see the rest of the house, has its own toolchain, or would clutter the HQ's history. Create it outside the HQ; the HQ keeps a pointer and the notes.
   - **The private folder** (`<theirname>-private`, beside the HQ) — when the work is about someone's health, family or money. Say why it isn't going in the HQ, and make the folder on their yes if it's the first time: `git init`, the kit's `.gitignore`, and never a remote. The project gets its own folder inside, with its README and status file there. Nothing about it goes in the HQ, and the memory in step 6 says only that it exists, where it is, and the general subject.
   - **Just a note** — when it isn't a project yet. Say so; a project that's really a question shouldn't get a folder.
   Say which you'd pick and why; the person decides.
4. **Make the skeleton.** `README.md` (the wish, verbatim, then the three-sentence version, then where things are) and `<slug>.status.md` (current state, next actions, decisions and their reasons — kept current by you from now on). **Never a `CLAUDE.md` in a project folder under the HQ**; you bring yourself along. **Nor in a project's own repo:** its conventions go in its `README.md`, where a collaborator finds them too, and a second `CLAUDE.md` would only compete with your charter. The README and status file live in the repo; the HQ keeps a one-line pointer in `projects/README.md`.
5. **Write the first plan** in the README or a `PLAN.md`: the outcome, written as what done looks like in checks that can come back no ("the chapter is drafted and the person has read it", not "make progress on the book"), the steps as you'd take them, the decision points that are the person's, what you'll need from them. Short. Then **stop and show it**: the plan is reviewed and improved *before* execution, every time. That review is where most of the value is.
6. **Log it.** A memory (`save-a-memory`, type `project`) with the project's name, where it lives, and the one-line wish — so the next session knows it exists — and a line in the session log.

## Three habits worth building in from day one

- **Agree on a destination before walking away.** If you'll work on this while the person is elsewhere, say which file the output lands in and what "done" means, so drift would be visible.
- **The status file is the source of truth for "where does this stand."** Update it when things change, not at the end.
- **The plan says whether it has been reviewed.** It opens with *Provisional* until the person approves it, then *Approved* with the date, so the state travels with what's being built on. If the person moves on without reviewing it, the plan still reads *Provisional*, and the next session sees that before building on it.

## What this skill never does

- Build before the plan is reviewed.
- Create a repo with a remote, or push, without the person's yes.
- Put a project's private material anywhere the house's disclosure rules wouldn't allow.
