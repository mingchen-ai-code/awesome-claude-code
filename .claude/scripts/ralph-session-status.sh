#!/bin/bash
# Check status of a Ralph planning session

set -euo pipefail

SESSION_ID="${1:-}"

if [[ -z "$SESSION_ID" ]]; then
  echo "Usage: ralph-session-status.sh <session-id>"
  echo ""
  echo "Available sessions:"
  ls -1 .plan/ 2>/dev/null || echo "  No sessions found"
  exit 1
fi

SESSION_DIR=".plan/${SESSION_ID}"

if [[ ! -d "$SESSION_DIR" ]]; then
  echo "Session not found: $SESSION_ID"
  exit 1
fi

echo "Ralph Session Status: $SESSION_ID"
echo "=================================="
echo ""

# Check master plan
MASTER_PLAN="${SESSION_DIR}/master_plan.md"
if [[ -f "$MASTER_PLAN" ]]; then
  echo "Master Plan: ${MASTER_PLAN}"
  echo ""

  # Extract and display DoD completion
  echo "Definition of Done Progress:"
  grep -E '^\s*- \[[ x]\]' "$MASTER_PLAN" | while read -r line; do
    echo "  $line"
  done
  echo ""
fi

# Check subplans
echo "Subplans:"
find "$SESSION_DIR" -name "plan.md" -type f | while read -r plan; do
  component_dir=$(dirname "$plan")
  component=$(basename "$component_dir")

  if [[ "$plan" != "$MASTER_PLAN" ]]; then
    status=$(sed -n '/^status:/p' "$plan" | head -1 | sed 's/status: *//')
    echo "  - $component: ${status:-unknown}"
  fi
done
echo ""

# Check for completion
if grep -q '<promise>Done</promise>' "$MASTER_PLAN" 2>/dev/null; then
  echo "STATUS: COMPLETED"
else
  echo "STATUS: IN PROGRESS"
fi
