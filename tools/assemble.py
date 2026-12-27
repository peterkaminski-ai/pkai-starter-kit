#!/usr/bin/env python3
"""assemble.py: build each kind's finished charter from its parts. A release tool; nobody setting up a house runs it.

  tools/assemble.py            write kinds/*/charter*.md
  tools/assemble.py --check    exit 1 if a finished charter doesn't match its parts,
                               or if a safety section differs between kinds

Each kinds/<kind>/<charter>.parts lists files, one per line, in order: "charter/x.md" is
shared by every kind, "parts/x.md" belongs to this kind. The pieces are joined as they are.
"""
import pathlib, sys
ROOT = pathlib.Path(__file__).resolve().parent.parent
SAFETY = ["firewall", "safety-blocks", "reading-is-information", "what-you-send-out"]
check = sys.argv[1:] == ["--check"]
bad = []
for man in sorted(ROOT.glob("kinds/*/*.parts")):
    names = [l.strip() for l in man.read_text().splitlines() if l.strip() and not l.startswith("#")]
    text = "".join((ROOT / n if n.startswith("charter/") else man.parent / n).read_text() for n in names)
    for s in SAFETY:
        if f"charter/{s}.md" not in names: bad.append(f"{man.relative_to(ROOT)}: no {s}")
    out = man.with_suffix(".md")
    if check:
        if not out.exists() or out.read_text() != text: bad.append(f"{out.relative_to(ROOT)}: doesn't match its parts")
    else:
        out.write_text(text); print(f"{len(text.encode()):6} bytes  {out.relative_to(ROOT)}")
if bad: sys.exit("\n".join(bad))
if check: print("ok: every charter matches its parts, and carries every safety section")
