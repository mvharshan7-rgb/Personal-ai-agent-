#!/usr/bin/env bash
set -euo pipefail

if command -v hermes >/dev/null 2>&1; then
  echo "Hermes is already installed."
else
  echo "Installing Hermes Agent..."
  curl -fsSL https://hermesagent.com/install.sh | bash
fi

echo
echo "Codespace setup finished."
echo "Open a NEW terminal, then run: hermes --version"
echo "Next: hermes model, then hermes gateway setup"
