#!/bin/bash
# List all Ralph planning sessions

set -euo pipefail

PLAN_DIR=".plan"

if [[ ! -d "$PLAN_DIR" ]]; then
  echo "No planning sessions found."
  exit 0
fi

echo "Ralph Planning Sessions:"
echo "========================"
echo ""

for session in "$PLAN_DIR"/*/; do
  if [[ -d "$session" ]]; then
    session_id=$(basename "$session")
    master_plan="${session}master_plan.md"

    if [[ -f "$master_plan" ]]; then
      # Extract status and project name from frontmatter
      status=$(sed -n '/^status:/p' "$master_plan" | head -1 | sed 's/status: *//')
      project=$(sed -n '/^project:/p' "$master_plan" | head -1 | sed 's/project: *//')

      echo "Session: $session_id"
      echo "  Project: ${project:-unknown}"
      echo "  Status: ${status:-unknown}"
      echo "  Path: $session"

      # Count subplans
      subplan_count=$(find "$session" -name "plan.md" -type f 2>/dev/null | wc -l | tr -d ' ')
      echo "  Subplans: $subplan_count"
      echo ""
    else
      echo "Session: $session_id (no master plan)"
      echo ""
    fi
  fi
done
