#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

mkdir -p "$HOME/.npm-global"
npm config set prefix "$HOME/.npm-global"

if [ -n "${CLAUDE_ENV_FILE:-}" ]; then
  echo "export PATH=\"$HOME/.npm-global/bin:\$PATH\"" >> "$CLAUDE_ENV_FILE"
fi
