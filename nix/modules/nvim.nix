{ pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim

    # Python
    pyright
    ruff

    # Bash
    bash-language-server
    shellcheck
    shfmt
  ];
}
