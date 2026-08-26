#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

npm config set prefix "$HOME/.npm-global"
npm install -g @anthropic-ai/claude-code

echo "export PATH=\"$HOME/.npm-global/bin:\$PATH\"" >> "$CLAUDE_ENV_FILE"
