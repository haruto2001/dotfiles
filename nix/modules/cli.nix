{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bat
    curl
    eza
    fd
    fzf
    gh
    ghq
    git
    htop
    jq
    neovim
    ripgrep
    sheldon
    starship
    tmux
    tree
    uv
    vim
    wget
    zoxide
  ];
}
