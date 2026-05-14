#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Ensure hook scripts are executable (git may not preserve permissions)
chmod +x "${CLAUDE_PROJECT_DIR}/hooks/run-hook.cmd" \
         "${CLAUDE_PROJECT_DIR}/hooks/session-start" \
         "${CLAUDE_PROJECT_DIR}/tests/skill-triggering/run-test.sh" \
         "${CLAUDE_PROJECT_DIR}/tests/skill-triggering/run-all.sh" \
         2>/dev/null || true
