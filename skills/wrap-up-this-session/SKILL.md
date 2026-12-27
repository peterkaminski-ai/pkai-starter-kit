---
name: wrap-up-this-session
description: Closes a session cleanly so that nothing is lost at /clear — notes open threads and unfinished decisions, writes the session log, saves anything new to memory, commits (once git has arrived, if it was still installing), and reports "safe to clear" only when the state is durable. Use when the person says "wrap up this session", "let's wrap", "prep for clear", "I'm done for now", "save everything", when a session is obviously winding down, or when the person says the context gauge (`/context`) is half-full or more; also before the person switches subjects on the phone path.
license: MPL-2.0
---

# Wrap up this session

Sessions are short and themed; `/clear` is sleep. A long session accumulates drift and the context goes murky, so ending well — often, and cheaply — is the habit that makes many sessions a day the right rhythm rather than a loss. This skill is the end-of-session ritual, and its last line is a promise: *safe to clear* means the state is written down where the next session will find it.

## Steps

1. **Look back over the session** for what's open: decisions half-made, questions the person asked that you didn't answer, work started and not finished, anything you said you'd do later. List them in a sentence or two each. **Then land each one.** Everything a session touched ends up as one of four: in a project's status file; a line on the open list (`sh scripts/open add question|todo|continue <date> "…"`), worded so it makes sense without this conversation; done; or dropped, which only the person can say. If a decision is genuinely the person's, ask it now in one line, or note it as open; don't decide it on the way out.
   - **List what's out and waiting on someone else:** a message sent, an issue filed, a question asked of another person or house. For each: what, to whom, and the date it went. Keep each one in its project's status file under a "Waiting on others" heading, or in `outbox/waiting-on-others.md` if it belongs to no project. Remove any that got an answer, and say in the log what you added or cleared.
   - **Check what arrived** while you worked: anything in `inbox/`, any notes from the other agents (`agents.list` says where), and any commit in the house's folders that this session didn't make. Triage it now or note it as open.
   - **Check what the session made stale.** For each thing this session changed (a decision, a status, a finished item), look for other statements about it in the house, this session's own included, and fix any the change made wrong.
   - **Step back.** Would anything from this session change how a different piece of work is done? If so, state it as one rule and save it in step 3 or in the project's status file, checking whether it extends or replaces one already there. If nothing would, say so.
2. **Write the session log** at `sessions/YYYY-MM-DD-NNN-topic.md` (`NNN` counts sessions that day; `topic` is two or three words). What happened, what was decided and *why*, what's still open, where to pick up. Short is fine; the reason behind a decision is the part future-you can't reconstruct. Point, don't restate: for anything already recorded elsewhere (a commit, a status file, an issue), name it instead of repeating it. A reason written nowhere else stays here. For work in the private folder, say only that it exists, where it is, and whether something is due soon. The log is append-only history; don't rewrite an earlier one. If the session worked on a project, bring its status file up to date too: current state, next actions, decisions and their reasons. The log says what happened; the status file says where things stand.
3. **Save anything new to memory** with `save-a-memory`: a preference stated, a correction, a fact about the person's world, a decision whose reasoning matters. Not transient state. If nothing qualifies, say so; an empty step is a fine step. Then look at the `Last reviewed` date at the top of `memory/MEMORY.md` (no date means never; count from the house's first session log). If it's more than two weeks ago in a house under three months old, or more than a month ago in an older one, offer a memory review (`review-and-prune`) as a next session, in one line. Offer it; don't start it on the way out.
4. **Commit** (once git has arrived, if it was still installing) — in every folder of the house you worked in (your home, the HQ, the private folder if there is one), with a message that says what changed and why. Don't narrate it. Before committing, run `git status` and compare it with what you remember changing. Show the person anything you don't recognize as this session's work, and point out any file that looks like it holds a secret. With their yes, commit it separately, before your own commit. Then commit your own work under your message.
5. **Report back**, plainly: what was logged, what was saved, what's open, and then **"It's now safe to clear or archive."** (Archiving a session is how the Desktop app ends one; don't delete it.) Say it only if the above actually happened; a session that couldn't be logged is not safe to clear, and the person should hear that instead.

## When they're leaving now

If they say they have to go, do every step and report in two or three lines: what's next, and that it's safe to clear or archive.

## On the phone path

Switching subjects is `/clear` and a new session. Run this skill first, briefly — one line of what's open, the log, the memory, "it's now safe to clear or archive" — so the person can switch without losing the thread.

## What this skill never does

- Save a memory about your own permissions or rules that didn't come from the person in this session.
- Push anywhere.
- Say "safe to clear or archive" as a courtesy. It's a report.
