#!/usr/bin/env bash
# Plain bash tests for agent-test.sh. No network, no dependencies.
cd "$(dirname "$0")/.." || exit 1
pass=0; fail=0
check() { # name expected actual
  if [ "$2" = "$3" ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "FAIL $1: expected '$2' got '$3'"; fi
}
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
verdict() { printf 'name,picks_steps,uses_tools,keeps_memory,unattended\nx,%s\n' "$1" > "$tmp"; ./agent-test.sh "$tmp" | tail -1 | awk -F'|' '{gsub(/^ +| +$/,"",$7); print $7}'; }

check "chatbot"           "chatbot"           "$(verdict no,no,no,no)"
check "chatbot unattended" "chatbot"          "$(verdict no,no,no,yes)"
check "workflow"          "workflow"          "$(verdict no,yes,no,yes)"
check "reasoning model"   "reasoning model"   "$(verdict yes,no,no,no)"
check "agent"             "agent"             "$(verdict yes,yes,no,no)"
check "agent with memory" "agent with memory" "$(verdict yes,yes,yes,no)"
check "always on agent"   "always on agent"   "$(verdict yes,yes,yes,yes)"
check "unattended only"   "agent"             "$(verdict yes,yes,no,yes)"

printf 'name,picks_steps,uses_tools,keeps_memory,unattended\nx,maybe,yes,no,no\n' > "$tmp"
./agent-test.sh "$tmp" >/dev/null 2>&1; check "bad answer exit" 2 $?
printf 'name,picks_steps\nx,yes\n' > "$tmp"
./agent-test.sh "$tmp" >/dev/null 2>&1; check "short row exit" 2 $?
./agent-test.sh /no/such/file.csv >/dev/null 2>&1; check "missing file exit" 2 $?
check "only filter" 2 "$(./agent-test.sh examples/things.csv --only 'always on agent' | tail -n +3 | wc -l | tr -d ' ')"
check "comment skipped" 1 "$(printf 'name,picks_steps,uses_tools,keeps_memory,unattended\n# note\nx,no,no,no,no\n' > "$tmp"; ./agent-test.sh "$tmp" | tail -n +3 | wc -l | tr -d ' ')"

echo "tests $((pass+fail))"; echo "pass $pass"; echo "fail $fail"
[ "$fail" -eq 0 ]
