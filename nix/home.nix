{ username, homeDirectory, ... }:

{
  imports = [
    ./modules/cli.nix
    ./modules/zsh.nix
    ./modules/bash.nix
    ./modules/starship.nix
    ./modules/fonts.nix
    ./modules/git.nix
    ./modules/tmux.nix
    ./modules/nvim.nix
  ];

  home.username = username;
  home.homeDirectory = homeDirectory;

  home.stateVersion = "25.11"; # Please read the comment before changing.

  home.sessionVariables = {
  };
}
