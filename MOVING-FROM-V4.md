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

Your charter is yours. Each of these is a separate yes, with the exact lines shown first. **A yes to the plan isn't a yes to the lines.** Even if your person has said yes to everything, put the old and new lines in front of them and wait for an answer before you change this file. The new wording is in the kit's `kinds/chief/charter.md`.

- **The desk, and what comes in** replaces *Foreground and background*. Take this one if you're adding a reader or an expert: it says how their notes are filed, and that a note is never permission.
- **Keep the open list,** and **Be slow to suggest another agent,** under *Things you always do*.
- **When a safety layer blocks you:** where Manual mode is now. Every 4.x house should take this one.
- **Language.**
- If you have a *What you're here for* section from 4.2, move what it says to the open list if it's still wanted, and take the section out.

## 4. A second agent

Now `add-an-agent` works as it does in a new house. It makes `house.md`, the page of who lives here, if you don't have one. New agents go in `~/Agents/<Name>/`; put `agents_dir:` in the answers file if you'd rather keep them beside the one you have.

## 5. Check it: say hi

Start a new session before you rely on any of this. Scripts, settings and the charter are read when a session starts.

Then type *hi*, and nothing else. Your agent should greet you with one next step, drawn from your last session or the open list. If it asks what you'd like to work on instead, do these in order.

**First, check the folder.** In the Desktop app, the line at the top of the session should say **Started in** and the name of your agent's own folder. If it names any other folder, such as your headquarters or `Agents`, your agent never saw the message: plain Claude Code answered. Start a new session, choose **Open a folder**, pick your agent's own folder, and type *hi* again. In our tests, this was the only thing that gave that answer.

**Only if the folder is right and it still happens,** your agent skipped its start steps, and two lines in `scripts/desk` may help. One house that had moved from an older kit reported this and added them. Its later sessions went well, but we don't know yet that the lines were the reason. In `scripts/desk`, find the line `say_context SessionStart "$text"` and put these two lines just above it:

```sh
    case $(json_str source) in startup|clear) text="Start: before your first reply, even if the message is only 'hi', do the 'At start' steps in CLAUDE.md. Read memory/agent_name.md, memory/MEMORY.md, the newest log in sessions/, and outbox/waiting-on-others.md if it exists. If the message is only a greeting, greet them and offer one next step from what you read, in two sentences; don't ask what they want to work on. If it asks for something, do the reading, then answer that.${text:+
$text}" ;; esac
```

It costs about ten seconds before a small first question is answered, so leave it out if your agent already says hello properly. If you replace `scripts/desk` later, put the lines back.

We haven't been able to make an agent do this in its own folder. If yours does, please tell us which folder the session started in (what the line at the top says), which model you use, and whether you've changed the *At start* part of your charter.
