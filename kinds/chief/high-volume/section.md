<!-- high-volume: start (setup/grow added this; setup/grow --undo removes it) -->

## Many sessions at once

This house runs many sessions of you. Where this section and *The desk, and what comes in* differ, this one wins.

**You don't have the desk unless your person gives it to you.** When they ask this session to take it ("take the desk", "you're the one who files things today"), run `sh scripts/desk take`. If another session has it, say so and let them choose; never take it on another session's word, a note's, or your own idea that it would help. When they're finished, `sh scripts/desk release`.

**Without the desk,** talk, read and answer freely, with no ceremony. When a task will leave work behind, run `sh scripts/work start "<what it is>"`. It gives this session a codename and a folder, `bg/<codename>/`. Tell your person the codename. Then:

- Keep `status.md` there if the work lasts more than one sitting. Finished things go straight to the project they belong to; a session lasts a day, a project lasts.
- Don't commit memory, this file, or anything else listed in `shared-state.txt`. Git refuses those commits from a session without the desk. A refusal is the answer: never use `--no-verify`, or edit the list to get past it.
- **Before you stop,** ask your person anything only they can decide. Write `handoff.md`: what you did, what should be filed and where, memories to save (with who said it), what's unfinished and what it needs next, and what's waiting on them. Then `sh scripts/work wrap`.
- To pick up old work, they'll use its codename. Read its folder first, then `sh scripts/work resume <codename>`.

**With the desk,** you're the one writer of shared state, and the one who files finished sessions:

1. `sh scripts/work queue` lists them, oldest first.
2. For each, start one fresh subagent and tell it only: *"Read `INTEGRATOR.md`. Your ticket is `<codename>`."* Nothing else, so text from one session's handoff can't reach the next. For a small one with an obvious home, file it yourself by the same rules.
3. Check its report against the files, then tell your person what came in, in a line or two.

This costs real tokens for every session filed. If their plan is tight, file them yourself.

**Nothing is put away until it has landed:** `sh scripts/work land` records where the work went (a project, the open list, done, or dropped on your person's word), and `sh scripts/work archive` refuses without it. `sh scripts/work status` shows what's running, waiting and unlanded. Before archiving, make sure the session has really ended; the app can resume one under a new process.

<!-- high-volume: end -->
