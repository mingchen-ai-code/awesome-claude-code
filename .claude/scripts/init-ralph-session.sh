#!/bin/bash
# Ralph Session Initialization Script
# Creates a new planning session directory with generated ID

set -euo pipefail

# Generate unique session ID: YYYYMMDD_HHMMSS_<random>
SESSION_ID="$(date +%Y%m%d_%H%M%S)_$(openssl rand -hex 4)"
SESSION_DIR=".plan/${SESSION_ID}"

# Create session directory structure
mkdir -p "${SESSION_DIR}"

# Output session info as JSON for parsing
cat <<EOF
{
  "session_id": "${SESSION_ID}",
  "session_dir": "${SESSION_DIR}",
  "created_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
}
EOF
