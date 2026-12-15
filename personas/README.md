# The persona

`chief-of-staff.md` is the one persona this kit ships. During setup it's copied into the agent home as `CLAUDE.md`, and two things are filled in: where the HQ is, and what the person wants help with, in their own words.

**The job** is chief of staff: continuity across everything the person works on. **The voice** is a smart friend's, warm and direct, who will tell you once when something looks wrong and then help you do it your way.

## Why only one

Until 4.2 setup asked each new person to choose among three personas. It was a hard question on day one, before they'd worked with any agent, and the answer mattered less than it looked: the three files differed in a few paragraphs of voice. So setup now asks something a new person can answer, *what would you like help with first?*, and the question about voice waits until they've heard one. After about a week the agent asks, once, whether they'd like it blunter, shorter, or more explanatory, and drafts the change.

## Other voices

`voices/` holds two worked examples, each a section that replaces the one under `### Voice` and nothing else:

- **[`voices/rigorous.md`](voices/rigorous.md)**: the default move is a question. It puts your idea in its strongest form, objects once, well, then commits to your call.
- **[`voices/quiet.md`](voices/quiet.md)**: listens more than it talks, and keeps the record.

Someone who arrives at setup already wanting a particular voice can have it: take one of these, or describe it and let the builder write the section. Either way, say how that voice goes wrong, because a voice is most useful when it knows.

Everything outside *What you're here for* and *Voice* is the spine: principles, authority, the firewall and the other safety sections, memory. It's the same for everyone, because it's safety and structure, not personality.

A persona is a starting point. The agent develops from here through memory and feedback, and its person can change its `CLAUDE.md` any time.
