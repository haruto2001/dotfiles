#!/usr/bin/env bash

set -euo pipefail

cat <<'MSG'

==========================================================
  chezmoi bootstrap complete.

  Next step: apply nix-darwin configuration.

    sudo nix run nix-darwin/master#darwin-rebuild -- \
      switch --flake ~/.local/share/chezmoi#lab

==========================================================
MSG
