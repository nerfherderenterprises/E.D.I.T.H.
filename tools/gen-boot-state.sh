#!/bin/bash
# E.D.I.T.H. boot-state generator (M1a native path) — regenerates the instruction file
# that gives every new session its bus state. Cron'd every 10 minutes.
# Make It Yours — replace the four paths below with your own (see README).
OUT="/path/to/your/.opencode/boot-state.md"
HUB="/path/to/your/journal-hub.md"
{
  echo "# boot-state (edith) — regenerated $(date -u +%Y-%m-%dT%H:%MZ)"
  echo "Journal tail (hub ledger):"
  grep "^### \[" "$HUB" | tail -3 | sed 's/^### \[/  - /; s/\]$//'
  echo ""
  echo "Active handoffs:"
  for f in "/path/to/your/HANDOFF.md" \
           "/path/to/your/SPEC.md"; do
    if [ -f "$f" ]; then echo "  - $(basename "$f") — present, mtime $(date -u -r "$f" +%Y-%m-%dT%H:%MZ)"; else echo "  - $(basename "$f") — absent"; fi
  done
  echo ""
  echo "Standing rule: check the journal tail and handoff files before speaking — the written layer is the continuity; sessions do not share minds."
} > "$OUT"
