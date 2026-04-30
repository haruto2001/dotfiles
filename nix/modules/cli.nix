{ pkgs, ... }:

{
  home.packages = with pkgs; [
    curl
    eza
    fd
    ghq
    git
    jq
    neovim
    ripgrep
    sheldon
    tmux
    tree
    uv
    vim
    wget
  ];

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.gh.enable = true;

  programs.bat.enable = true;

  programs.htop.enable = true;
}
