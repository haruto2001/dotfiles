#!/usr/bin/env bash

set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Skipping Homebrew install (not macOS)"
  exit 0
fi

if command -v brew >/dev/null 2>&1; then
  echo "Homebrew already installed"
  exit 0
fi

echo "Installing Homebrew..."

NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
