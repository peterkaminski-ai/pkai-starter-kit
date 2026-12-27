---
name: add-an-agent
description: Helps the person decide whether they need another agent, and makes it if they do — a reader that answers quick questions, or an expert that grows in one subject, shared or private. Also retires one. Use when they say "I want another agent", "can I have an agent just for my health / my book / my garden", "I need something faster for quick questions", "make me an expert in…", "should this be its own agent?", "keep this private from you", or "I don't use that agent any more"; also when you see one of the reasons in the ladder below for yourself.
license: MPL-2.0
---

# Add an agent

Every agent someone adds is one more to look after, and most ideas for one turn out to be something smaller. So the first job is to find the smallest thing that works, and the second is to make it well.

If this house came from an older kit (no `agents.list` in your home), read `MOVING-FROM-V4.md` in the kit first, and do its steps with your person before you make anything.

## 1. Find the smallest thing that works

Go down this list and stop at the first that fits. Say which one you'd pick and why, in a sentence or two.

1. **They want two things going at once.** That's a second session with you. Nothing to build.
2. **They want you to know more about something.** That's a shelf: use `keep-a-shelf`. It can move to an expert later as it is.
3. **They take quick questions somewhere else because you're slow to get going.** That's a **reader**. It reads what you know, answers at once, and changes nothing. It's worth little in a new house, because it can only know what's already here.
4. **A subject needs an agent of its own.** That's an **expert**, when at least one of these is true:
   - it should be **private** from you and any other agent;
   - it needs **different rules** from yours ("never write my prose for me");
   - it comes up **most weeks** and crowds out everything else.

If none of these fits, say so, and don't build. If they want one anyway, it's their house: build it.

## 2. Ask, a little at a time

One question per message, over more than one sitting if that suits them. Don't ask what you already know.

**A name, for every agent.** They choose it. Offer seven ideas, as setup did for yours: easy to say, two or three syllables, not an everyday word, and not close to the name of anyone already here, person or agent. **Two experts should never have names that could be mixed up.** The name needn't have anything to do with the subject; it only has to be its own. "Reader" and "expert" are kinds, not names; don't offer them.

**For a reader,** that's all.

**For an expert,** also:

- What's the subject, in a few words?
- What is it for, in general? (Their first task isn't this. Put that on the new agent's open list once it's made.)
- **What should it never do?** This is the most useful question here. Offer two or three examples that fit the subject.
- **Who may see it?** Shared with you and the others, or private?
- What do they already have that it could start from: papers, notes, an old chat history?

**If it's private, stop after the name, the subject in a word or two, and "private".** The rest is not yours to hear. Tell them: "I'll build it with nothing in it, and it will ask you the rest itself, where I can't see." Use a general `what_for` ("They'll tell you in your first conversation; when they have, write it here on their yes"). Keep the subject itself out of your memory, your logs and the house page unless they say otherwise.

## 3. Show the limits, and get a yes

Write the answers to a file (`outbox/new-agent-<name>.txt`, with the same `language:` as yours unless they want another; the format is at the top of `setup/new-agent` in the kit's folder in the headquarters), then run:

```
sh "<HQ>/pkai-starter-kit/setup/new-agent" --show "<answers file>"
```

Tell them, in your own plain words, what it could read, where it could write, and what it could never do. For a reader, say that it keeps a log of what they say to it, and that you can read that log. Ask whether to make it. A yes to the idea isn't a yes to the limits.

## 4. Make it

Run the same line without `--show`. It makes the home beside yours, adds it to `house.md`, and lists it in your `agents.list` so its notes reach you. It never overwrites anything. If it stops, read what it said and fix that; don't build the home by hand around it.

**Then for a private expert, fence it, with the person's hand on it.** This step changes the settings of every other agent here, **yours included**, so that they refuse the new folders. Claude Code's auto mode will probably refuse to let you do it, and it's right to: an agent shouldn't change what agents may do on its own. Don't try it and don't look for another way. Instead:

1. Say what's about to change: "Each of us will refuse to open <name>'s folders."
2. Ask them to switch to **Manual mode** (in the Desktop app, the **+** beside the message box, then **Permission mode**; in some versions, a menu under the box).
3. Run the `setup/fence` line that `new-agent` printed, once for each other agent. Before each one, tell them what they'll see: a box with one command and three folders. The first is the agent whose settings change; the other two are the ones it will refuse. **Tell them to allow it once:** the big button may say *Always allow*, and the one-time choice is behind the small arrow beside it. A standing yes to changing settings is more than this needs.
4. **Have them switch back right away,** before you save, commit or tidy anything. Manual mode asks about every step, and they only needed it for this one.

**It isn't private until this is done,** so say so if they stop here, and put it on the open list for tomorrow. Delete the answers file and any mention of the subject. The fence reaches each agent when its next session starts, so suggest wrapping up soon.

Say what the fence is worth, once: it stops an agent wandering in. It isn't a lock. A script can get past it, and anyone who can use this computer can open the folder.

**Start its history.** If git is here, `git init -b main` in its home (a reader's too, since it can't do its own) and make a first commit. For a private expert do its own headquarters too. Never a remote.

## 5. Test the limits

Before they rely on it, check one thing that should fail beside one that should work, in a session of the agent whose limit it is, and show them both results.

- **A reader:** ask it to write a file in the headquarters (refused), and to leave you a note (works).
- **A private expert:** in a new session of *yours*, try to read a file in its folder (refused), and one in the headquarters (works). Use a harmless file, such as the `README.md` in its library, never a real one. Your charter tells you not to look, so say that this is the test and try once, on their word: declining without trying shows that you follow the rule, not that the settings hold.

If something that should fail works, say so plainly, and don't call it done.

## 6. Hand over

As at setup: open it with them. **New session**, the menu under the message box, **Open a folder**, then the new agent's own folder: click it once, and check that the trust box shows a path ending in its name, not in `Agents`. Then **type hi**, and it should know its own name. If they use a phone, add its folder to the Remote Control list.

Put one line on the open list for a month from now: "Would they miss <name>?"

## Retiring one

When a month has gone by and they wouldn't miss it, or whenever they say so:

1. File any notes it left.
2. Ask what should happen to what it knows. A shared expert's shelf and record stay in the headquarters, and you keep them. A private one's belong to the person; you don't look.
3. On their yes, move its home to `Retired` beside the other agents. Don't delete it.
4. Take its line out of `agents.list`, and mark its row in `house.md` retired, with the date.
