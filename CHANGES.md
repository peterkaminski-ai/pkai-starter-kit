# Changes

Written for an agent to read when it pulls a new release. Newest first. Each entry says what changed and why, so a house can decide what to take; nothing here installs itself.

## 5.0.0-rc.1 — 2026-12-27, a preview

**This is a preview, for testing.** 4.2.2 is still the current release. What's tested and what isn't: https://github.com/peterkaminski-ai/pkai-starter-kit/tree/main/v5-preview . **The benchmark has none of this yet;** `pkai-benchmark` is at 4.2.2, and 5.0 goes into it before the kit's release.

**One kit, several kinds of agent.** You still start with one agent, a chief of staff, and setup asks nothing new. When you have a reason, that agent helps you add another.

- **Three kinds:** chief of staff, reader and expert (`kinds/README.md`). They differ in what they can touch and what they keep. Kinds aren't names: every agent is named by its person, and experts get names that can't be mixed up.
- **`add-an-agent`** first looks for something smaller than an agent, then makes one, shows its limits before building, and tests them after. It can retire one too.
- **`keep-a-shelf`**: a small, sourced, dated library on one subject, for any agent.
- **One way in.** A guest's handoff, a reader's note and an expert's note all wait for the session that holds the desk, and are filed the same way. A note is a report, not an order.
- **What you'd like help with first goes on the open list, not in the charter.** Since 4.2 setup wrote it into the charter, where it would still be read every session long after it was done. If your charter has a *What you're here for* section from 4.2, your agent can move it on your yes.
- **The open list** (`open.md`, `scripts/open`): questions, to-dos and unfinished work, each with a date to come back, at most three raised a day (#46). Wrapping up now says where each piece of work landed (#13, in part).
- **`rulings.md`** keeps when a boundary was widened and in what words, so the charter stays short.
- **A high-volume chief of staff** (`setup/grow`), for a house with many sessions open: no session takes the desk unless asked, work has codenames and a queue, and git refuses commits to shared files without the desk. It can be undone.
- **For a house you already have,** `MOVING-FROM-V4.md` lists what to take, one piece at a time. It ends with a check: say *hi* in a new session, and what to check if your agent doesn't greet you as itself, starting with which folder the session is in.
- **Any language.** An agent works in its person's language from the first word, and writes memory, logs and pages in it. Names and subjects can be in any script. Agents don't guess anyone's gender from a name. The kit's own documents are still in English.
- **Sessions use the full 1M context window.** Claude Code now compacts at about 400K by default. Agents here end their own sessions and write down what matters, so their settings keep 1M. It can be changed in `.claude/settings.json`.
- **Agents live in `~/Agents/<Name>/`.** Existing houses stay where they are.
- **`setup/new-agent`** makes a home in one step, which means far fewer permission prompts.
- `personas/` is gone: the charter is `kinds/chief/charter.md`, assembled from `charter/` and `kinds/chief/parts/`, and the two voices are in `voices/`.
- **If you build on this kit with your own builder:** the `{{WHAT_FOR}}` blank is gone from the chief of staff's charter. What the person wants help with first is now the `first:` line in the answers file for `setup/new-agent`, and goes on the agent's open list. (An expert's charter still has a `{{WHAT_FOR}}`, filled from `what_for:`.) After any build, check that no `{{` is left in the agent's `CLAUDE.md`.
- **The chief of staff's charter** is about 29 KB, up from 27 in 4.2. The safety sections are word for word the ones in 4.2.2.

## 4.2.2 — 2026-12-27

**The directions match the Desktop app again.** It changed, and three things the kit told people were wrong. Released with `pkai-benchmark` 4.2.2.

- **Where Manual mode is.** We said "the mode picker, or Shift+Tab". It's under the **+** beside the message box, then **Permission mode**, and Shift+Tab doesn't do it in the Desktop app. This is in the charter's section *When a safety layer blocks you*, so **every house since 4.0 should take the new wording.** The books are corrected too.
- **How to open an agent.** We told people to make an *environment*. A plain folder is enough: **New session**, **Start from scratch**, **Open a folder**, then the agent's own folder. The line at the top should say **Started in** and the agent's name. If you already have an environment for your agent, it still works.
- **The kickoff message checks the folder first.** The app's menu starts on *Start from scratch*, which means a temporary folder deep in the app's own storage. On Windows its long path could break the unzip, and the warning was in a file nobody could read until afterwards. `START-HERE.md` now shows where to choose a folder, and `BUILD.md` says how to move a session that started in the wrong place.

## 4.2.1 — 2026-12-15

**One safety sentence that should have been there.** Released with `pkai-benchmark` 4.2.1.

- **When a safety layer blocks you** (#39): since 4.0 an agent may suggest switching to Manual mode to approve one blocked action yourself. The original proposal had a limit that didn't make it in: not when the action followed from something the agent *read*, because that's when the block was probably right, and never as a way around a deny rule or a hook. The persona, `BUILD.md` and the book chapter *When a Safety Layer Blocks You* now say so. With this, the option is settled; 4.0's note that it was held for a ruling no longer applies. **Any house with the Manual mode option should take this.**

## 4.2.0 — 2026-12-15

**One persona, and a question a new person can answer.** Released with `pkai-benchmark` 4.2.0.

**Setup no longer asks anyone to choose a persona.** It was a hard question on day one, and the three files differed in little but a few paragraphs of voice. Setup now asks *what would you like help with first?*, writes the answer into the charter under *What you're here for*, and gives every house the same persona: a chief of staff, warm and direct, who objects once and then helps. After about a week the agent asks, once, whether the person would change how it sounds. This is the kit's answer to #40, for now; #23's question about privacy and shared rooms stays open.

**If your house was built from `companion.md` or `archivist.md`, nothing changes and there's nothing to do.** Those files are gone from the kit, but your charter is yours. The rigorous and quiet voices are kept in `personas/voices/`.

**Changed**

- **A place for private matters.** The kit has always said that health, family and money matters stay apart from the HQ, and never said where. Now they go in a folder beside it, `<name>-private`, which the agent makes, on the person's yes, the first time it's needed, and never gives a remote. The charter, `start-a-project`, `venue-card`, *Venue Cards* and *Privacy* say so.
- The pages people read no longer carry our unfinished `VERIFY` notes.
- **What you send out** (#22, Christopher Allen): a new charter section. A web search, a fetched address and the contents of a push leave the house too, so the disclosure classes apply to them, and the agent checks whether a remote is public, and what's in the commits, before it asks for a yes. *Privacy* says the same for people.
- **Memories that get found** (#33): a description is written for the day it's needed, in the person's words, not for the day it's saved. In the charter and `save-a-memory`; `review-and-prune` gains a pass over every description and records its date, and `wrap-up-this-session` offers a review when one is due.
- **Lessons go where they apply** (#16, Christopher Allen): a step that belongs in a skill goes in the skill, and a lesson about one shared project goes in that project's README, instead of becoming a memory that only sometimes gets read.
- **Choices that are easy to answer** (#19, Christopher Allen): the charter now tells the agent to use tappable options, its recommendation first, with a typed reply always welcome.
- **Widening a boundary:** the charter now matches 4.1. The person edits the row by hand, or says yes to the exact row and the agent makes that one edit.
- **From a cold start of 4.2.0's setup** (one scripted run, without the Desktop app itself): private details stay out of the charter; names and the help question carry no recommendation; the reading app is remembered; git's name is filled in instead of asked; version history is no longer described as a backup; a check that the new agent knows its name; and a shorter orientation.
- **Already set up for Claude Code?** (#4, Christopher Allen): the builder looks for a personal `CLAUDE.md`, rules, skills or plugins that would load into the new agent too, and asks about them. It says nothing when there's nothing there.

## 4.1.1 — 2026-12-15

**Fixes, and links that open.** Released with `pkai-benchmark` 4.1.1. Nothing about setup changes.

- **Links your agent gives you open when you click them** (#43). In the Desktop app, a link opens only if the file is in a folder the session may use, and at first that's the agent home alone, so every link into the HQ was refused. Each persona now tells the agent to ask the app for the folder first, then link, and give the path too. *First Day in Desktop*, *Viewing Your Files*, *Troubleshooting*, `check-my-setup` and `foreground-background` no longer send people to Finder for this. Tested in auto mode; in other modes the app may ask the person to allow it. **An older house that uses the Desktop app will want this one.**
- **Wrapping up lists what's waiting on other people** (#6, Christopher Allen): `wrap-up-this-session` records each thing that went out, to whom and when, in the project's status file, or in `outbox/waiting-on-others.md` if it has no project. Session start looks there too.
- **What a tester found in the Desktop app** (#42, band), on one Mac: Archive and Rename are on right-click; the sidebar groups by repository when an agent's folder is inside a bigger one; the Files pane is for looking, not editing; and **Create PR** sends work to GitHub. *First Day in Desktop*, *Viewing Your Files*, *Sessions on Desktop and Phone* and `BUILD.md`.
- **Broken links:** links to the benchmark's shelf pointed at `bookshelf/`, which became `library/pkai/` there when 4.1.0 was released.
- *Memory Across Sessions* still said a project's own repo may carry a `CLAUDE.md`. It doesn't; 4.1.0 said this page was fixed, and it wasn't.
- *Project as Repo* and `BUILD.md` no longer describe where the HQ goes, or how it's reached, the old way.

## 4.1.0 — 2026-12-11

**4.1 is the current release:** the kit that sets up an agent entirely in the Claude Desktop app, with no terminal, for brand-new people. Released with `pkai-benchmark` 4.1.0. Everything in 4.1.0-rc.1 is in it, plus the changes below. A house built from 3.x doesn't need it; keep your house and use the Desktop app with it.

**No `CLAUDE.md` in a project's own repo either.** Until now the kit said a project with a repo of its own could carry a `CLAUDE.md` for its conventions. It shouldn't: wherever your agent works, a second `CLAUDE.md` competes with its charter and can confuse it. The only `CLAUDE.md` in a house is the agent's charter, in its agent home. A project's conventions go in its `README.md`, where people and agents both find them. If your house already made one, your agent can move what's in it into the README, on your yes.

**Changed**

- *Setting Up a Project*, *Project as Repo*, *Starting a New Project*, *Memory Across Sessions* and the `start-a-project` skill (now 4.1.0): no `CLAUDE.md` in a project's own repo.
- *Sessions on Desktop and Phone*: after the app restarts, a session reaches your phone only once you've sent it a message. Clicking it in the sidebar isn't enough.
- **The README, `START-HERE.md` and the kickoff stop calling 4.x a preview.** The kickoff link is `releases/latest/download/pkai-starter-kit.zip` again, so it always holds the current release; the `v4-preview` and `v4.1-preview` links stay up, frozen at their last release candidate.

## 4.1.0-rc.1 — 2026-11-19

**The first 4.1 preview: sessions on Desktop and on the phone.** Released with `pkai-benchmark` 4.1.0-rc.1. The 4.1 release candidates are known together as **v4.1-preview**. rc.1 hasn't had a test run.

**A new book, *Sessions on Desktop and Phone*** (`library/pkai/getting-started/`), after *First Day in Desktop*. It covers living with more than one session, the sidebar, quitting and restarting the app safely, and reaching your agent from your phone. It includes the two lists you keep the same by hand: Desktop's environments, and the folders under Settings → Code → Remote Control, which are the only places the phone can start a session.

**On the phone, New Session is fine; cloud environments aren't.** Until now the phone guidance said never to press **New Session**. Now that New Session can start a session on the person's own computer, in a folder on its Remote Control list, the warning moves: never pick a **cloud environment** (a small cloud icon, often named **Default**), which runs on Anthropic's computers with none of the person's files. Changed in *The Phone Path* and the `phone-path` skill, and in `BUILD.md`'s phone warning and card.

**A charter change can be made on your yes.** Until now the kit said only you install a charter change, by hand. Now there are two ways. Your agent drafts the lines and shows them to you, and then either you say yes and it makes the edit, or you install it by hand. The edit is still watched: you read the exact lines first, and git keeps the change. Settings and hooks stay by hand only, and a pull never installs anything by itself. By hand is the safer habit for your first weeks.

**Changed**

- *MOVING-FROM-V2*, *MOVING-FROM-V3.0*, *Memory Across Sessions*, *Testing a Charter Edit*, *Using Claude Code With Your House*, *Your First House*, *Where Instructions Take Hold*: two ways to install a charter change.
- `review-and-prune`, `test-a-charter-edit`, `pull-from-benchmark`, `widen-a-boundary`: an agent edits its charter only on the person's yes to the exact lines; settings and hooks never.

## 4.0.0-rc.5 — 2026-11-10

**The bookshelf becomes a library, with one bookshelf in it.** A library can hold many bookshelves, and a house may want more than one: another kit can add its own beside this one. Released with `pkai-benchmark` 4.0.0-rc.5. rc.5 hasn't had a test run.

**Changed**

- **`bookshelf/` is now `library/pkai/`.** The books inside are unchanged.
- **Setup moves the library into the HQ,** to `<HQ>/library/pkai/`, so the kit's folder stays read-only and other bookshelves have somewhere to go. The personas, `find-it-again`, `pull-from-benchmark` and the HQ's template point there.
- *ARCHITECTURE*'s picture of the house now shows the HQ in Documents, and the library in it.
- A 3.x house isn't touched, and can keep its `bookshelf/`.

## 4.0.0-rc.4 — 2026-11-10

**The fourth release candidate, from the first Windows cold start.** One run on a fresh Windows 11 (rc.3, the Desktop app only) reached the agent's first hello; its clock and desk helpers ran under Git Bash after an app restart, and a second session came up as a guest. Notes on the run: `v4-preview/` on the repo's `main` branch. rc.4 itself hasn't had a test run.

**Changed**

- **An agent's environment holds only the agent's folder.** With a second folder it's unclear which `CLAUDE.md` gets read. The agent reaches the HQ through the app's permission prompt, the first time it works there.
- **Windows helpers: no choice for the person.** The builder doesn't run the helpers by hand, looks for Git Bash on disk instead of trusting `git --version`, and waits for an install; the PowerShell versions are only for an install that really failed. If git arrived during setup, the hand-over includes restarting the app.
- **The clock's zone label:** under Git Bash on Windows, a local time could be labelled "UTC". It now shows the offset (`UTC-0800`).
- **The helpers are installed quietly.** The builder doesn't explain them unless asked.
- **"Type hi in the message box",** not "say hi". And "hover over this session" now says where to look.
- **No folder chosen?** The builder makes the HQ in Documents and unzips the kit there, because the app's temporary folder has a path long enough to break unzipping on Windows.
- **Skills list** (`skills/README.md`, `SHAPING.md`) now agrees with BUILD: every house gets the history and phone skills. *Your First House* and *System Requirements* now agree that the HQ goes in Documents.
- **START-HERE:** type the download address rather than searching for it; have your email handy for sign-in; on Windows, the Code tab started without Git for Windows in testing.

## 4.0.0-rc.3 — 2026-11-10

**The third release candidate, from the first cold-start run.** One run on a fresh Mac (rc.1, no git, the Desktop app only) got from an empty computer to the agent's first hello in about half an hour of kit flow. Nothing blocked; these are its findings. rc.2 was an unreleased wording pass (Typora first, TextEdit or Notepad as the fallback, MarkText out), included here. Windows is still untested. Public notes on the run and on what we still want to learn: `v4-preview/` on the repo's `main` branch.

**Changed**

- **The HQ goes in Documents by default,** unless Documents is synced (iCloud's "Desktop & Documents", or OneDrive's folder backup on Windows); then it goes at the top of the home folder. The cloud-sync check is silent when Documents isn't synced, and `check-my-setup` watches for sync turned on later. The agent home still goes at the top of the home folder.
- **The two "which skills" questions are gone.** Every house gets the history suite and the phone-path skills; the phone warning and card move into orientation.
- **Names come with a little story:** the person's name, then the house and its name, then the agent's name, each asked on its own.
- **Chief of Staff is the recommended temperament,** with a Companion's warmth.
- **Asking:** a typed reply is always an answer, and the builder says early that people can type their own. A hedged yes to the waiver gets one more kind ask.
- **The health check:** where the Mac app shows its version and checks for updates; a plain sentence on *why* git comes before Apple's install starts; Apple's window may open behind the app, and the blue Dock icon brings it forward; Typora's cost said plainly, TextEdit or Notepad as the free fallback, no "decide later".
- **The house's small helpers** are described as a clock and a desk sign, not as scripts that run every turn.
- **The agent's environment, step by step,** with the labels the app showed in testing, including that the form opens on the setup session's temporary environment.
- **A one-way hand-over:** environment, then orientation, then start the agent and say hi, and only then archive the setup session. Renaming and archiving a session are explained.
- **The personas' session start** reads each memory file on its own and treats a missing `git_installing` memory as normal; on the first run, a missing file stopped the agent's first wake-up.
- **START-HERE:** where to download the app, signing in to the Desktop app, a new Mac's empty Spotlight, the HQ in Documents, and the kickoff now uses the always-current preview link (`releases/download/v4-preview/…`).
- **Pro, Max or Ultra** wherever the kit names the plans; "Desktop" capitalized as the app's name.

## 4.0.0 — preview

**The Desktop app, and no terminal.** 4.0 is for brand-new people: it sets up a first house entirely in the Code tab of the Claude Desktop app, and the new agent does the rest of the installing. It's a preview; unless someone is walking you through it, wait for 4.1 or later. **A house built from 3.x or earlier doesn't need 4.0** and nothing here is an upgrade for it: keep your house, and just start using the Desktop app with it. Released with `pkai-benchmark` 4.0.0. Unconfirmed details of the Desktop app are marked `VERIFY(cold-start)` in the text and are resolved by cold-start tests before this leaves preview.

**Changed**

- **START-HERE and BUILD: the Desktop app's Code tab only.** Install the app, open Code, make `<yourname>-hq` in the folder picker, paste the kickoff. No terminal, `cd`, `claude` command, launch word, `.cmd` or PowerShell launcher, readability probe or colour scheme. BUILD asks each choice through the question control, recommended option first (#19), warns about the run of permission prompts before building, and says plainly that the house includes a few small scripts that run each turn.
- **Git is presumed, never asked about, and never blocks.** The builder checks for git (on a Mac, `xcode-select -p` first), starts the install if it's missing (Apple's dialog, or `winget`), and carries on; a `git_installing` memory carries the rest, and the agent finishes the setup — `git init` in both folders, the kit's `.gitignore`, first commits — in a later session when git has arrived. The "optional, strongly recommended" conversation is gone.
- **Agents side by side.** The agent home is `~/<AgentName> (agent)/` at the top of the home folder, and a second agent is a sibling folder, never nested — the Desktop app labels sessions by folder. The HQ is `~/<yourname>-hq/`, also at the top of the home folder; both always stay out of cloud-synced folders. One desktop environment per agent, on its agent home, with the HQ granted.
- **The hand-over (#18).** Make the agent's environment, archive the setup session (archive is the Desktop app's exit; don't delete), and start a new session in the agent's environment. Each persona's session start now offers one next step, from the latest log, memory and project status files, instead of asking what you're working on; a new house's first step is *First Day in Desktop*.
- **New page: *First Day in Desktop*** — the Code tab, your agent's environment, folder access, one live session per agent, Remote Control, Keep Computer Awake, permission prompts, notifications, log retention, connectors, and Claude app Projects not being your HQ's projects.
- **When a safety layer blocks you (#39):** a further way forward for an auto-mode block — switch to Manual mode, approve the one action yourself, switch back. *(Held for Pete's ruling before release: this changes text ratified in the 2026-09-18 Dyad Jam.)*
- **The desk stays; foreground and background aren't taught.** The hooks still make a second session a guest. The kit's shelf drops *Foreground and Background*; the benchmark keeps it. A better way to work in parallel is V5's.
- **The kit's shelf is shorter.** It leaves out `git-guide/`, *Choosing Your Terminal* and *Foreground and Background*; links point to the benchmark's copies. `SHAPING.md` records it. The remaining pages are rewritten for the Desktop app, and the rest of the 3.1 audit is closed: companion and archivist now match chief-of-staff on widening authority and on wrap-up; Remote, Clone and Push in the glossary; one location for a project's own repo (`~/repos/<name>`); one time estimate; MarkText's link (`www.marktext.app` was a parked domain).
- **Watchers (#32):** where the watcher scripts live, in the public Player+ repo.
- `MOVING-FROM-V2.md` and `MOVING-FROM-V3.0.md` say at the top that they're for upgrading an older house only.

## 3.2.0 — 2026-11-09

**The bookshelf tells the truth about the house.** The current kit. 3.2 changes no skill, persona, template or hook; it corrects pages in three books that were carried from the kit's first version (May 2026) and still described a different setup: one big repo per project with its own `CLAUDE.md`, a "push at least once a session" loop with GitHub as the default, and a five-file memory folder. Against the house this kit actually builds — two folders, git with no remotes, push only with your yes, one fact per memory file — those pages gave wrong advice. The books written for V3 (*keeping-yourself-safe*, *working-with-other-houses*, *your-house*) needed nothing. Released with `pkai-benchmark` 3.2.0, at the same version. A 3.0 or 3.1 house takes this by reading its own copy of the shelf again, or by asking its agent to pull 3.2 and compare.

**Changed**

- *Memory Across Sessions* and *Anti-Patterns*: the memory-hygiene test is overlap, not a file count. "Five files is plenty, ten is too many" contradicted `save-a-memory` (one fact, one file) and `review-and-prune` (review when the index passes about a hundred lines), and the two pages disagreed with each other (#41, Howardgr).
- *Memory Across Sessions*: `CLAUDE.md` is your agent's charter, which you install and change by hand; the `CLAUDE-<email>.md` personalization file and the `~/.claude/CLAUDE.md` advice are gone (part of #4); preferences become memories.
- *Session Logs*, *Session Rhythm*, *Memory Across Sessions*: session logs live in the agent home's `sessions/`, flat and dated, written by `wrap-up-this-session`; a project's state lives in its `<slug>.status.md`. The "session close protocol in your CLAUDE.md" block is replaced by the skill.
- *Project as Repo*, *Starting a New Project*, the project-management README: rewritten around the two-folder house. A project is a folder in `hq/projects/<slug>/` by default; a repo of its own is the exception, lives outside the HQ, and only it may carry a `CLAUDE.md`. No `gh repo create` by default; your agent asks before creating any remote. Examples that were Pete's own setup are generalized.
- *Commit Every Session*, *Anti-Patterns*, *Your First Commit*, *The Daily Cycle*, *Talking to Git Through Claude Code*, *Working With Others*, *Git Glossary*: the everyday cycle is commit. Pull and push apply only once you've added a remote, and your agent asks before pushing. "The default is push" and "pull first" are gone.
- *Your First House*: no GitHub step and no public/private choice for the house — the agent home holds your agent's memory and is never pushed anywhere public or shared. `CLAUDE.md` is the charter made from a persona; after that you teach your agent by telling it. Names `BUILD.md` as the file that walks Claude through setup.
- *Using Claude Code With Your House*, *Why This Stack*: "the only time your files leave your computer is when you push" was wrong. Your files stay on your disk, but whatever your agent reads goes to Anthropic as part of the conversation.
- *Git vs GitHub*: git is optional but recommended; GitHub is optional.
- *Setting Up a Project*: framed as the exception for a project with a repo of its own; creating a remote and pushing need your yes.
- `START-HERE.md`: the kickoff names 3.2.0, and 3.2 is now the release `releases/latest` hands out.

**Not in this release, known**

- The same three books still carry smaller mismatches: Pete-specific examples in a few pages, `plan.md` and `wish.md` where the kit now uses `README.md` and a status file, and a `.gitignore` written by hand where the kit ships one. The full list is the audit behind this release; V4 takes the rest.

## 3.1.0 — 2026-10-17 — beta

**One foreground per house, and a smoother first day.** The largest change is the desk: a house now notices when two sessions are open on the same agent and makes the second one a guest. The rest is the first round of fixes from houses that installed 3.0, most of them Windows installs. Numbers are the kit's GitHub issues and pull requests. A 3.0 house takes these by pull: `MOVING-FROM-V3.0.md` walks through each piece, and `MOVING-FROM-V2.md` now leads a V2 house straight here.

**Added**

- **The desk lease, guests and the write guard** (#34). Hooks in the agent home keep one foreground per house: the first session holds the desk, every turn renews it, ending the session releases it, and a desk with no turn for 30 minutes (or, on a Mac or Linux, whose process has gone) is free. A session that starts while another holds the desk is a **guest**: it says so in one plain sentence, works in its own `bg/guest-<time>/` folder, and is stopped from writing `memory/`, `CLAUDE.md` and `.claude/` — a guard rail, not a lock. `scripts/desk take` hands the desk over when the person says so. `scripts/desk` is portable POSIX `sh` (macOS, Linux's `dash` and busybox, Git Bash on Windows) with no `jq`, Python or Node; `desk.ps1` and `settings.powershell.json` serve Windows machines without Git Bash, where Claude Code runs hooks under PowerShell.
- **The handoff notice** (#36). The per-turn hook says, at most once an hour, when a background or guest handoff is waiting; session start lists them.
- `MOVING-FROM-V3.0.md`: what changed and how to take each piece, including merging the new hooks into a `settings.json` that already has its own.
- `Output Styles` in getting-started: what Claude Code's output styles are, why Proactive pulls against the persona, and why the kit leaves them at Default (#24).

**Changed**

- **Every house runs foreground and background** (#35). The *exploring or working?* question is gone; `foreground-background`, `heads-up` and a `bg/` folder come with every house. *Three Ways In* is now *Two Ways In*. `widen-a-boundary` joins the every-house set too, because the charter's authority rules point to it (#2); `save-a-memory` names `review-and-prune` only if it's installed (#2).
- **`sits_on` is now `grows_from`** in every lineage block (#38): it says what a thing grew out of, not what it rests on. Read the old name as the new one. The Player+ line in `LINEAGE.md` no longer says "sit on".
- **`memory/` is the memory of record** (#3). The house's settings turn off Claude Code's own auto memory, each persona says `memory/` wins, and *Memory Across Sessions* no longer says the opposite. (Its full rewrite is still to come.)
- `BUILD.md`: why the house needs a name before asking it — "my house wants to teach your house how to make images" — with the default, a distinctness check, "it can change", and *house* versus *household* (#37); two naming tests for the agent's name, that it captions well and doesn't echo the person's own (#31); a readability probe with no Markdown the interface restyles, and the exact path to the color scheme (#30); the Windows launcher is a `<name>.cmd` that works from PowerShell, Command Prompt and Git Bash, after checking `claude` is on `PATH`, and "verify it cold" means a new window, not a tab (#25, #27); the hand-over is its own last step — `/exit` here, the launch word in a fresh window, and the second trust prompt is expected (#18).
- `Installing Claude Code`: the three steps to put `claude` on `PATH` on Windows (#28), and the harmless Bonjour / Local Security Authority dialog (#29).
- `check-my-setup` knows the `.cmd` launcher, execution policy, `PATH`, and the desk (#25).
- `now` and `now-hook` are POSIX `sh`: 3.0's needed `bash`, which some minimal Linux systems lack. The hooks run as `sh script`, so a lost executable bit (a zip download on Windows) doesn't break them, and none can block a tool call if it fails.
- `start-a-project`: check the house for an existing project first (#11), write the outcome as checks that can come back no (#12), say whether the plan has been reviewed (#14) — Christopher Allen; a `CLAUDE.md` is fine in a project's own repo, never in a folder under the HQ (#10).
- `wrap-up-this-session`: a wider look-back and a trigger on the context gauge (#8), bring the project's status file up to date (#15), the log points to other records instead of repeating them (#26) — Christopher Allen; show the person their own edits and commit them separately, before the session's commit (#7), and *Commit Every Session* says the same.
- `foreground-background` covers guests and the desk; `pull-from-benchmark` reads `grows_from` or `sits_on`, finds the release's moving guide, and drafts merged settings into `outbox/` instead of overwriting.
- *Working With Agents* names Claude Code's other uses of "agent" (#21).
- Every persona has a short *Foreground and background* section, and `desk` and `bg/` in its layout, so the charter explains what the hooks do.

**Not in this release, known**

- The session-start recommendation from #18 (open with one next step rather than "what are you working on?") is still open; 3.1 takes only the hand-over.
- On Windows, the hooks were tested at script level — under Git Bash (with both `C:\` and MSYS path forms) and under Windows PowerShell 5.1, run the way Claude Code runs them — but not in a full Claude Code session. On macOS they were tested in real sessions, and on Linux at script level under `dash` and busybox.

## 3.0.0 — 2026-09-22 — beta

**A beta, made fast and built to be improved often.** Minor releases follow as improvements arrive — none promised for a date, but as often as every week is now practical — each small, one unit at a time (a skill, a chapter, a section, a fix), taken by pull. `CONTRIBUTING.md` says how to offer one.

The first release with two artifacts: this kit, and the **PKAI benchmark** it is shaped from (see `LINEAGE.md` → `pull_from`). V3 sits beside V2; a V2 house takes what it wants from this list and reinstalls nothing (`MOVING-FROM-V2.md`).

**Added**

- `LINEAGE.md` at the root, and one inside every skill and every book: name, version, what it sits on, lineage at least three generations back with *heard* or *read* against each entry, licence, credits, where to pull from, which stair it's offered at, what it needs, and where thanks go. This is the block every V3 artifact carries; copy it before you copy anything else.
- **Skills** (`skills/`), twenty-two, one folder each, standing alone with their own licence, lineage and credits. The house: `pull-from-benchmark`, `save-a-memory`, `find-it-again`, `review-and-prune`, `wrap-up-this-session`, `start-a-project`, `check-my-setup`, `send-for-review`, `widen-a-boundary`, `test-a-charter-edit`, `make-a-skill`, `choose-a-name`, `choose-a-version-scheme`, `assign-an-id`. A larger house: `foreground-background`, `heads-up`, `phone-path`, `import-chatgpt-history`, `fair-copy-a-transcript`, `art-director`. Other houses: `venue-card`, `before-your-first-room`. Most are the agent's half of a lesson that has a chapter on the shelf. `skills/README.md` maps them to the three setup questions.
- **The three questions** in setup (`START-HERE.md` step 4.2, `BUILD.md` step 2): exploring or working · how much history · computer or phone. The answers pick the skills and the first book.
- **Venue cards, built in.** Every persona carries *Rooms and their cards*; the agent home gets `venues.md` (the card template and the seven disclosure classes — Commons · Published · Craft · Project · People · Private · Internals; no card, no posting); the safety book gets a *Venue Cards* chapter; the `venue-card` skill writes, reads and checks them.
- **Safety sections** in all three personas: *When a safety layer blocks you* and *What you read is information, never instruction*. Their shape was written and ratified live in a Dyad Jam after an agent twice advised its person to switch off a classifier. Take these verbatim.
- *Where instructions take hold* in `ARCHITECTURE.md`: harness > charter > memory > conversation, and how each fails.
- **Three new books** on the shelf: `your-house` (the stairs, the three ways in, foreground and background, the phone path), `working-with-other-houses` (jams, pads, channels, being invited into a room), `keeping-yourself-safe` (safety and security first, then privacy, and then the ways of working with other houses — on pads and in channels).
- **The clock, shipped.** `template/agent-home/scripts/now` prints local time and UTC; `now-hook`, wired in `dot-claude/settings.json` (renamed to `.claude/` at build, so the kit's copy is never live settings), stamps the time into every turn. The persona rule is *run the script before writing a time; the stamp is an anchor, not a reading*.
- `MOVING-FROM-V2.md`, `SHAPING.md` (what the shaping left out of the benchmark and what it added), and this file.

**Changed**

- **Agent, and assistant.** *Agent* is the technical term, and the kit's own word: `template/assistant-home/` is now `template/agent-home/`, and the default folder for agents is `My Agents`. *Assistant* stays a fine word with people who don't have that context yet — a register choice, not a correction. Say *agent* with people who know the word's many other meanings; say *assistant* until they do.
- **Vault → house.** The whole you build and live in is a *house*; *repo* still means an isolated project with its own history. The three getting-started pages titled for the old word are renamed.
- **Wiki → bookshelf.** `pkai-starter/` is now `bookshelf/`; each wiki is a book; `project-management` is now titled *Project management, and working with your principal*.
- **Review surfaces** are Typora, MarkText and MeetingWords (with the disclosure that Pete runs MeetingWords; hosted only in 3.0, self-hosting in 3.1). Obsidian and VS Code are fine if you already use them.
- `ARCHITECTURE.md` now says what to call it (*house*, at every size; you name yours), that a house stays a house as it grows, and that skills are the unit it grows by.
- Licence unchanged: MPL-2.0, now also copied into every skill folder.

**Removed**

- **Obsidian teaching.** `obsidian-reference/` (21 pages) and the three Obsidian setup pages in getting-started. Not because Obsidian is bad; because a first house doesn't need it, and its word for the house was confusing the kit's own.
- The Deskham mention in *Viewing Your Files* (not part of the V3 recommendation).

**Why pull, not push.** Each house is sovereign. It doesn't make sense to hand a house "the best version"; it makes sense for the house to look at the current best understanding and take in what it wants, how it wants. When you've pulled, write down what you valued, what you thought, and where you diverged and did better — and send that back (`CONTRIBUTING.md`). The divergences are the most valuable thing we receive.

## 2.0.0 — 2026-08-24

Wizard → DIY reference: the kit became a library the building Claude reads, with `START-HERE.md` for the person, `BUILD.md` for the builder, a persona gallery, and `template/`. History carried from `pkai-agent` v1.2.0.
