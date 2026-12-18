#!/usr/bin/env bash
# agent-test.sh: sort things into chatbot, workflow, reasoning model or agent.
# Usage: ./agent-test.sh things.csv [--only VERDICT]
# Exit codes: 0 ok, 2 bad input.
set -u

usage() {
  cat <<'USAGE'
Usage: agent-test.sh FILE.csv [--only VERDICT]

CSV header: name,picks_steps,uses_tools,keeps_memory,unattended
Each answer is yes or no. Lines starting with # are skipped.

Verdicts: chatbot, workflow, reasoning model, agent, agent with memory, always on agent
USAGE
}

file=""
only=""
while [ $# -gt 0 ]; do
  case "$1" in
    --help|-h) usage; exit 0 ;;
    --only) only="${2:-}"; shift 2 ;;
    *) file="$1"; shift ;;
  esac
done

if [ -z "$file" ]; then usage >&2; exit 2; fi
if [ ! -r "$file" ]; then echo "Cannot read $file" >&2; exit 2; fi

awk -F, -v only="$only" '
function yn(v) { gsub(/^ +| +$/, "", v); v = tolower(v); return v }
function mark(v) { return (v == "yes") ? "yes" : "no" }
BEGIN {
  print "| Name | Picks its own steps | Uses tools | Keeps memory | Unattended | Verdict |"
  print "|---|---|---|---|---|---|"
}
/^#/ || /^[ \t]*$/ { next }
NR == 1 && $1 == "name" { next }
{
  if (NF != 5) { printf "Line %d: expected 5 columns, got %d\n", NR, NF > "/dev/stderr"; bad = 1; next }
  name = $1; gsub(/^ +| +$/, "", name)
  s = yn($2); t = yn($3); m = yn($4); u = yn($5)
  if ((s != "yes" && s != "no") || (t != "yes" && t != "no") || (m != "yes" && m != "no") || (u != "yes" && u != "no")) {
    printf "Line %d: answers must be yes or no (%s)\n", NR, name > "/dev/stderr"; bad = 1; next
  }
  if (t == "no" && s == "no") v = "chatbot"
  else if (t == "yes" && s == "no") v = "workflow"
  else if (t == "no" && s == "yes") v = "reasoning model"
  else if (m == "yes" && u == "yes") v = "always on agent"
  else if (m == "yes") v = "agent with memory"
  else v = "agent"
  if (only != "" && only != v) next
  printf "| %s | %s | %s | %s | %s | %s |\n", name, mark(s), mark(t), mark(m), mark(u), v
}
END { exit bad ? 2 : 0 }
' "$file"
