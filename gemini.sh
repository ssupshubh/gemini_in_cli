#!/usr/bin/env bash
set -Eeuo pipefail

APP_DIR="/home/vpn/gemini-cli"
VENV="$APP_DIR/.venv"
PY="$VENV/bin/python"
CHAT="$APP_DIR/chat.py"

# Load your environment (for GEMINI_API_KEY, etc.)
# Safe under bash; won't trigger the BASH_VERSION issue.
[[ -f "$HOME/.profile" ]] && source "$HOME/.profile"
[[ -f "$HOME/.bashrc"  ]] && source "$HOME/.bashrc"

if [[ -z "${GEMINI_API_KEY:-}" ]]; then
  echo "ERROR: GEMINI_API_KEY is not set. Add it to ~/.bashrc or export it before running."
  exit 1
fi

cd "$APP_DIR"

# Ensure venv exists (auto-create if missing)
if [[ ! -x "$PY" ]]; then
  echo "Virtualenv missing — creating and installing deps..."
  python3 -m venv "$VENV"
  "$PY" -m pip install --upgrade pip google-genai
fi

# Activate venv and run chat
source "$VENV/bin/activate"
exec python "$CHAT" "$@"
