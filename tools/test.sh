#!/bin/sh
# test.sh — checks setup/, the kinds and the scripts in a throwaway house. No Claude needed.
#   sh tools/test.sh [WORKDIR]     run it from the kit; works on macOS, Linux and Git Bash
# It makes WORKDIR/kit-test-<pid>/ and leaves it there, so you can look.
kit=$(cd "$(dirname "$0")/.." && pwd); W="${1:-${TMPDIR:-/tmp}}/kit-test-$$"; mkdir -p "$W" || exit 2; W=$(cd "$W" && pwd)
win=""; case $(uname -s) in MINGW*|MSYS*|CYGWIN*) win=1; W=$(cygpath -m "$W") ;; esac
unset CLAUDE_CODE_SESSION_ID CLAUDECODE CLAUDE_PROJECT_DIR CLAUDE_PID
pass=0; fail=0
ok() { if [ "$2" = "$3" ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "FAIL  $1"; echo "      wanted [$2] got [$3]"; fi; }
has() { case "$3" in *"$2"*) pass=$((pass+1)) ;; *) fail=$((fail+1)); echo "FAIL  $1"; echo "      no [$2] in [$(printf %s "$3" | head -c 400)]" ;; esac; }
hasnt() { case "$3" in *"$2"*) fail=$((fail+1)); echo "FAIL  $1"; echo "      found [$2]" ;; *) pass=$((pass+1)) ;; esac; }
q() { "$@" >/dev/null 2>&1; echo $?; }
HQ="$W/My Documents/dana-hq"; AG="$W/Agents"; mkdir -p "$HQ/projects"
na() { sh "$kit/setup/new-agent" "$@" 2>&1; }
base() { printf 'person: Dana\nhq: %s\nagents_dir: %s\n' "$HQ" "$AG"; }

# --- the first agent
{ base; printf 'kind: chief\nname: Wren\nfirst: A cookbook & "four" notebooks, \\1 $HOME {{NAME}} & more.\n'; } > "$W/chief"
has "show makes nothing" "Wren, a chief" "$(na --show "$W/chief")"; ok "show made nothing" no "$([ -e "$AG/Wren" ] && echo yes || echo no)"
has "chief is made" "made: " "$(na "$W/chief")"; C="$AG/Wren"
has "the first wish is on the open list, exactly" 'A cookbook & "four" notebooks, \1 $HOME {{NAME}} & more.' "$(cat "$C/open.md")"; hasnt "and not in the charter" "notebooks" "$(cat "$C/CLAUDE.md")"
hasnt "the template comment is gone" "<!-- kind:" "$(cat "$C/CLAUDE.md")"
ok "never overwrites" 2 "$(q sh "$kit/setup/new-agent" "$W/chief")"
has "on the house page" "| Wren | chief |" "$(cat "$HQ/house.md")"
# --- refusals
bad() { { base; printf '%b' "$2"; } > "$W/bad"; ok "refuses $1" 2 "$(q sh "$kit/setup/new-agent" "$W/bad")"; }
bad "no name" 'kind: chief\n'; bad "a path as a name" 'kind: chief\nname: ../x\n'; bad "an unknown kind" 'kind: king\nname: A\n'
bad "a reader with no chief" 'kind: reader\nname: A\n'; bad "a private reader" "kind: reader\nname: A\nprivate: yes\nchief: $C\n"
bad "an expert with no subject" "kind: expert\nname: A\nchief: $C\n"; bad "a command in a name" 'kind: chief\nname: a$(id)\n'
printf 'kind: chief\nname: B\nperson: D\nhq: %s\nagents_dir: %s\n' "$HQ" "$HQ/in" > "$W/bad"; ok "refuses a home inside the HQ" 2 "$(q sh "$kit/setup/new-agent" "$W/bad")"
printf 'kind: chief\nname: B\nperson: D\nhq: %s\nagents_dir: %s\n' "$HQ" "$W/OneDrive/x" > "$W/bad"; ok "refuses a synced folder" 2 "$(q sh "$kit/setup/new-agent" "$W/bad")"
# --- experts
{ base; printf 'kind: expert\nname: Juniper\nchief: %s\nsubject: Growing vegetables\nwhat_for: Tomatoes.\nrule: No pesticides.\nrule: Dana decides.\n' "$C"; } > "$W/ex"; na "$W/ex" >/dev/null; J="$AG/Juniper"
has "both rules arrive" "- No pesticides.
- Dana decides." "$(cat "$J/CLAUDE.md")"
ok "the shelf exists" yes "$([ -f "$HQ/library/growing-vegetables/README.md" ] && echo yes)"
has "its notes reach the chief" "Juniper|expert|" "$(cat "$C/agents.list")"
{ base; printf 'kind: expert\nname: Osric\nchief: %s\nsubject: knees\nprivate: yes\nwhat_for: Ask Dana.\n' "$C"; } > "$W/pr"; na "$W/pr" >/dev/null; O="$AG/Osric"; OP="$W/My Documents/osric-private"
ok "a private expert has its own headquarters" yes "$([ -d "$OP/record" ] && echo yes)"
hasnt "the house page doesn't say the subject" "knees" "$(cat "$HQ/house.md" "$C/agents.list")"; hasnt "a private expert isn't listed" "Osric" "$(cat "$C/agents.list")"
# --- the reader, and fences
{ base; printf 'kind: reader\nname: Pip\nchief: %s\n' "$C"; } > "$W/rd"; na "$W/rd" >/dev/null; P="$AG/Pip"
has "a reader is fenced from what's already private" "osric-private/**" "$(cat "$P/.claude/settings.json")"
sh "$kit/setup/fence" "$C" "$O" "$OP" >/dev/null; n1=$(cksum < "$C/.claude/settings.json"); has "fencing twice says so" "already refused" "$(sh "$kit/setup/fence" "$C" "$O" "$OP")"; ok "and changes nothing" "$n1" "$(cksum < "$C/.claude/settings.json")"
ok "no blanks left anywhere" "" "$(grep -rl '{{[A-Z_]*}}' "$J" "$O" "$P" "$HQ/house.md" "$HQ/library" "$OP" 2>/dev/null | grep -v /skills/)"
if [ -z "$win" ] && command -v python3 >/dev/null; then for a in Wren Juniper Osric Pip; do ok "$a's settings are valid JSON" 0 "$(q python3 -m json.tool "$AG/$a/.claude/settings.json")"; done; fi
# --- the reader's guard
has "a guard that fails blocks the write" '"onFailure": "block"' "$(grep -A 8 PreToolUse "$P/.claude/settings.json" | cat - "$P/.claude/settings.json" | grep -A 4 scripts/guard)"
has "line endings stay put" "eol=lf" "$(cat "$C/.gitattributes")"
g() { printf '{"session_id":"s","tool_name":"%s","tool_input":{"file_path":"%s","content":"x"}}' "$1" "$2" | sh "$P/scripts/guard"; }
ok "a new note is allowed" "" "$(g Write "$P/notes/2027-01-05-1430-milk.md")"
for t in "Write|$P/CLAUDE.md" "Write|$HQ/x.md" "Write|$P/notes/../CLAUDE.md" "Write|$P/notes/filed/x.md" "Write|$P/notes/x.sh" "Edit|$P/notes/a.md" "Write|" "Write|$P/notesx/a.md"; do has "guard refuses $t" '"deny"' "$(g "${t%%|*}" "${t#*|}")"; done
for t in mcp__claude_ai_Gmail__send_message mcp__x__delete_event mcp__x__trash_file mcp__x__label_thread mcp__x__get_and_delete Agent SendMessage CronCreate Artifact; do has "guard refuses the tool $t" '"deny"' "$(g $t '')"; done
for t in mcp__claude_ai_Gmail__search_threads mcp__x__list_events mcp__ccd_directory__request_directory; do ok "guard leaves $t to the app" "" "$(g $t '')"; done
echo hi > "$P/notes/old.md"; has "a note is never changed" '"deny"' "$(g Write "$P/notes/old.md")"
[ -n "$win" ] && ok "a Windows path to a new note is allowed" "" "$(g Write "$(cygpath -w "$P/notes/new.md" | sed 's/\\/\\\\/g')")"
[ -n "$win" ] && has "a Windows path elsewhere is refused" '"deny"' "$(g Write "$(cygpath -w "$HQ/x.md" | sed 's/\\/\\\\/g')")"
# --- the reader's start and its log
printf -- '- [Tea](tea.md) — Dana drinks oolong\n' >> "$C/memory/MEMORY.md"; has "the reader starts with the chief's memory" "oolong" "$(sh "$P/scripts/reader-start")"
printf '{"session_id":"s","prompt":"What\\u0027s \\"tea\\"?\\nSecond line, caf\303\251"}' | sh "$P/scripts/turn-log" prompt
printf '{"last_assistant_message":"Oolong. C:\\\\x"}' | sh "$P/scripts/turn-log" reply; L=$(cat "$P"/turns/*.md)
has "the log has the question" '"tea"?
Second line, café' "$L"; has "and the reply" 'Oolong. C:\x' "$L"
# --- other scripts and languages
{ base; printf 'kind: expert\nname: さくら\nchief: %s\nsubject: 野菜づくり\nwhat_for: トマトを育てたい。\nlanguage: 日本語\nrule: 農薬はすすめない。\n' "$C"; } > "$W/ja"; na "$W/ja" >/dev/null
has "a Japanese agent is made" "work in **日本語**" "$(cat "$AG/さくら/CLAUDE.md")"; ok "with its shelf" yes "$([ -f "$HQ/library/野菜づくり/README.md" ] && echo yes)"
{ base; printf 'kind: expert\nname: Íñigo\nchief: %s\nsubject: salud\nprivate: yes\nwhat_for: Pregunta.\nlanguage: Español\n' "$C"; } > "$W/es"; na "$W/es" >/dev/null; ok "an accented private agent" yes "$(ls -d "$W/My Documents/"*igo-private >/dev/null 2>&1 && echo yes)"
has "no language given means English" "work in **English**" "$(cat "$C/CLAUDE.md")"
has "fencing works in any script" "さくら" "$(sh "$kit/setup/fence" "$C" "$AG/さくら" && grep さくら "$C/.claude/settings.json")"
# --- the open list
mv "$C/open.md" "$W/first-open.md"; export PKAI_TODAY=2027-01-10; op() { sh "$C/scripts/open" "$@" 2>&1; }
op add todo 2027-01-09 "call the plumber" >/dev/null; op add question 2027-01-08 "which oven?" >/dev/null; op add continue 2027-01-10 "index" >/dev/null; op add todo 2027-01-10 "fourth" >/dev/null; op add todo 2027-03-01 "later" >/dev/null
D=$(op due); has "oldest first" "O-002" "$(printf '%s\n' "$D" | head -n 1)"; ok "three at most" 3 "$(printf '%s\n' "$D" | grep -c .)"
op asked O-002 >/dev/null; D=$(op due); hasnt "asked once a day" "O-002" "$D"; ok "asked counts toward three" 2 "$(printf '%s\n' "$D" | grep -c .)"
op asked O-001 >/dev/null; op asked O-003 >/dev/null; ok "then nothing more today" "" "$(op due)"; has "tomorrow it returns" "O-002" "$(PKAI_TODAY=2027-01-11 op due)"
op close O-002 "gas & <that>" >/dev/null; hasnt "closed is closed" "O-002" "$(op list)"; ok "can't close twice" 2 "$(q sh "$C/scripts/open" close O-002 x)"
op later O-001 2027-02-01 >/dev/null; has "later moves the date" "O-001 · 2027-02-01" "$(op list)"; ok "a bad date is refused" 2 "$(q sh "$C/scripts/open" add todo soon x)"
# --- the desk, ordinary
h() { printf '{"session_id":"%s","tool_name":"Write","tool_input":{"file_path":"%s"}}' "$2" "${3:-}" | sh "$C/scripts/desk" "$1"; }
S1=$(h start s1); hasnt "the first session has the desk" GUEST "$S1"; has "notes waiting are shown" "Pip:notes/old.md" "$S1"
PKAI_TODAY=2027-01-12; has "due items are shown" "O-003" "$(h start s1)"
has "the second is a guest" GUEST "$(h start s2)"; has "a guest can't write memory" '"deny"' "$(h guard s2 "$C/memory/x.md")"; ok "the desk can" "" "$(h guard s1 "$C/memory/x.md")"
mv "$P/notes/old.md" "$P/notes/filed/"; hasnt "a filed note isn't waiting" "old.md" "$(h start s1)"
ok "holds, for the holder" 0 "$(CLAUDE_CODE_SESSION_ID=s1 q sh "$C/scripts/desk" holds)"; ok "holds, for the guest" 1 "$(CLAUDE_CODE_SESSION_ID=s2 q sh "$C/scripts/desk" holds)"
h end s1; h end s2
# --- what the documents promise
cp -R "$C" "$W/hi"; awk '/^```sh/ { on = 1; next } /^```/ { on = 0 } on' "$kit/MOVING-FROM-V4.md" > "$W/hi.fix"
awk -v f="$W/hi.fix" '/^    say_context SessionStart "\$text"$/ { while ((getline l < f) > 0) print l } { print }' "$C/scripts/desk" > "$W/hi/scripts/desk"; rm -rf "$W/hi/.desk"
hi() { printf '{"session_id":"h1","source":"%s"}' "$1" | sh "$W/hi/scripts/desk" start; }
has "the moving guide's hi fix works in a new session" "don't ask what they want to work on" "$(hi startup)"; has "and after /clear" "Start: before" "$(hi clear)"; hasnt "and not on resume" "Start: before" "$(hi resume)"
case $(cat "$kit/VERSION.md") in *-rc.*) ln=/download/v5-preview/ ;; *) ln=/releases/latest/download/ ;; esac
has "the kickoff's link fits the version" "$ln" "$(grep '^> First check' "$kit/START-HERE.md")"
# --- high volume
cp "$C/CLAUDE.md" "$W/before.md"; ok "grow needs git" 2 "$(q sh "$kit/setup/grow" "$C")"
gi() { git -C "$C" -c user.name=t -c user.email=t@example.com -c commit.gpgsign=false "$@"; }
gi init -q -b main; gi config core.autocrlf false; gi add -A; gi commit -qm start; ok "grow" 0 "$(q sh "$kit/setup/grow" "$C")"; ok "grow twice is refused" 2 "$(q sh "$kit/setup/grow" "$C")"
ok "grow refuses a reader" 2 "$(q sh "$kit/setup/grow" "$P")"; gi add -A; gi commit -qm grow
has "no session takes the desk by itself" "doesn't have it" "$(h start a1)"; has "and it can't write memory" '"deny"' "$(h guard a1 "$C/memory/x.md")"
w() { s=$1; shift; CLAUDE_CODE_SESSION_ID=$s sh "$C/scripts/work" "$@" 2>&1; }; cm() { CLAUDE_CODE_SESSION_ID=$1 gi commit -qm x -- "$2" 2>&1; }
N=$(w a1 start "test soup"); N=${N%%:*}; M=$(w a2 start "test bread"); M=${M%%:*}; ok "codenames differ" yes "$([ -n "$N" ] && [ "$N" != "$M" ] && echo yes)"
has "one folder per session" "already has" "$(w a1 start again)"; has "no wrap without a handoff" "handoff.md first" "$(w a1 wrap)"
echo x >> "$C/memory/MEMORY.md"; has "git refuses without the desk" "refused" "$(cm a1 memory/MEMORY.md)"; echo x > "$C/bg/$N/n.md"; gi add -f "bg/$N/n.md"; ok "other files are fine" "" "$(cm a1 "bg/$N/n.md")"
ok "take the desk" 0 "$(CLAUDE_CODE_SESSION_ID=a3 q sh "$C/scripts/desk" take)"; ok "only one can" 1 "$(CLAUDE_CODE_SESSION_ID=a2 q sh "$C/scripts/desk" take)"; ok "the desk commits memory" "" "$(cm a3 memory/MEMORY.md)"
echo y >> "$C/memory/MEMORY.md"; ok "the person always can" "" "$(gi commit -qm byhand -- memory/MEMORY.md 2>&1)"
echo done > "$C/bg/$N/handoff.md"; has "wrap" "waiting to be filed" "$(w a1 wrap)"; ok "queue" "$N" "$(w a3 queue)"
has "only the desk lands" "only the session" "$(w a2 land "$N" done x)"; has "a running one can't land" "still running" "$(w a3 land "$M" done x)"; has "no archive before landing" "hasn't landed" "$(w a3 archive "$N")"
has "land" "landed: project" "$(w a3 land "$N" project "projects/soup")"; ok "the queue is empty" "" "$(w a3 queue)"; has "archive" archived "$(w a3 archive "$N")"
has "resume brings it back" "brought back" "$(w a4 resume "$N")"; has "empty names are refused" "which codename" "$(w a3 land "" done x)"; has "so is the archive itself" "which codename" "$(w a3 hold archive x)"
ok "release" 0 "$(CLAUDE_CODE_SESSION_ID=a3 q sh "$C/scripts/desk" release)"
ok "undo" 0 "$(q sh "$kit/setup/grow" --undo "$C")"; ok "undo puts the charter back exactly" 0 "$(q cmp "$W/before.md" "$C/CLAUDE.md")"; hasnt "and the desk is taken by itself again" "doesn't have it" "$(h start z1)"
echo "$pass passed, $fail failed   ($(uname -s), in $W)"; [ "$fail" = 0 ]
