# Moving from an earlier kit

> For a house that already exists. A new setup never uses this.

**Nothing is reinstalled, and nothing you have stops working.** Your agent keeps its name, home, memory and charter. It stays where it is, whatever its folder is called. This note is for your agent to read with you: it proposes, you decide, one item at a time, and you can stop after any of them. It was written for houses from 4.x. A 3.x house can use it too, once it has the desk (`scripts/desk`).

Before starting, commit the agent's home, so there's a version to go back to. Put the new kit's folder in the headquarters beside the old one, or in its place.

## 1. The new skills: touches `.claude/skills/`

Copy in `add-an-agent` and `keep-a-shelf`. `keep-a-shelf` needs nothing else. Take the newer `wrap-up-this-session` and `foreground-background` too, unless you've changed yours; then compare first.

## 2. The scripts: touches `scripts/`, and `.claude/settings.json` if you like

- Copy `template/agent-home/scripts/open` in, and replace `scripts/desk` with the new one. If you changed yours, look at the difference first. The new `desk` works with the settings you have, and is what notices other agents' notes and what's due.
- Copy `agents.list` and `rulings.md` from `template/agent-home/` into the home.
- In `.claude/settings.json`: add `"permissions": { "deny": [] }` if there's no deny list (a private expert needs one). Add `"autoCompactWindow": 1000000` if you'd rather decide yourselves when a session ends. **The person makes these changes, or approves them in Manual mode.**

## 3. The charter: touches `CLAUDE.md`

Your charter is yours. Each of these is a separate yes, with the exact lines shown first. The new wording is in the kit's `kinds/chief/charter.md`.

- **The desk, and what comes in** replaces *Foreground and background*. Take this one if you're adding a reader or an expert: it says how their notes are filed, and that a note is never permission.
- **Keep the open list,** and **Be slow to suggest another agent,** under *Things you always do*.
- **When a safety layer blocks you:** where Manual mode is now. Every 4.x house should take this one.
- **Language.**
- If you have a *What you're here for* section from 4.2, move what it says to the open list if it's still wanted, and take the section out.

## 4. A second agent

Now `add-an-agent` works as it does in a new house. It makes `house.md`, the page of who lives here, if you don't have one. New agents go in `~/Agents/<Name>/`; put `agents_dir:` in the answers file if you'd rather keep them beside the one you have.

Start a new session before you rely on any of this. Scripts, settings and the charter are read when a session starts.
