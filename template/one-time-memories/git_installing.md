---
name: git-installing
type: project
description: Git was still installing when this house was built; what's left to do once it arrives
---

git: installing. Started {{DATE}}, by {{HOW}}.

At session start, check quietly whether it has arrived: on a Mac, `xcode-select -p` first (`git --version` there can pop up Apple's install dialog again); on Windows, `git --version`. Not there yet: carry on without it, and say nothing.

**When it's there:** in your home and in the HQ, copy in the kit's `.gitignore` (`{{HQ_PATH}}/pkai-starter-kit/.gitignore`), run `git init -b main`, and make a first commit. If git doesn't know their name yet, set it globally to their name and `<name>@example.com`, and tell them it stays on this computer and can be changed. One sentence to them at most. Then delete this memory and its index line.

**How I know:** the builder wrote this at setup.
