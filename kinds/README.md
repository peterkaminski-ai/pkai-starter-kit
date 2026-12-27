# The kinds of agent

This kit can make three kinds of agent. Setup makes a **chief of staff**. That agent can make the others later, with its `add-an-agent` skill, when there's a reason to.

| | Chief of staff | Reader | Expert |
|---|---|---|---|
| **For** | Getting things done, across everything | Quick questions, and thinking out loud | One subject, deeper every month |
| **Reads** | Your house | Your house, except what's private | Its subject, and the HQ if it's shared |
| **Writes** | Its home and the HQ | New notes to the chief of staff, and nothing else | Its home, its shelf and its record |
| **Remembers** | You and your work | Nothing of its own; it reads the chief of staff's memory | You, within its subject |
| **Starts** | With a greeting and one next step | With your answer | Where the subject left off |
| **Its limits are held by** | Its charter, widened as trust grows | Its settings | Its charter, and settings on the *other* agents if it's private |
| **Goes wrong by** | Getting slow and heavy | Being asked to do things | Sounding surer than its sources |

**These are kinds, not names.** You name every agent yourself. Give two experts names you'd never mix up; a name needn't have anything to do with the subject.

**Kind, subject and voice are separate.** The kind is the structure above. The subject is yours: tomatoes, a novel, your knees. The voice is how it sounds, and any agent can change it (`voices/`).

**An agent isn't a session.** If you want two things going at once, open a second session with the agent you have.

## When to add one

Start at the top, and stop at the first that fits.

1. Another **session** of the same agent, for two things at once.
2. A **shelf** of notes your agent keeps, for a subject you want it to know better.
3. A **reader**, when you catch yourself asking a chatbot because your agent takes too long to get going.
4. An **expert**, when a subject has to be private, needs rules of its own, or comes up most weeks and crowds out the rest.

## A chief of staff for a busy house

Some houses end up with many sessions open every day. A chief of staff can grow into a **high-volume** one: same agent, same memory, with more machinery for keeping sessions out of each other's way. It costs ceremony and tokens, so wait until you need it. `foreground-background` says when, and `setup/grow` does it and undoes it.

## For people working on the kit

Each folder has `parts/`, the sections that belong to that kind, and a `.parts` file that lists them in order with the shared ones from `charter/`. `tools/assemble.py` joins them into the finished charter beside it. Edit the parts, never the finished file. `tools/assemble.py --check` and `sh tools/test.sh` should pass before a release.

**The test for a new kind:** does it need different folders, different limits, or a different rule about memory? If not, it's a subject or a voice.
