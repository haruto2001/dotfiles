{ username, homeDirectory, ... }:

{
  imports = [
    ./modules/cli.nix
    ./modules/zsh.nix
    ./modules/starship.nix
  ];

  home.username = username;
  home.homeDirectory = homeDirectory;

  home.stateVersion = "25.11"; # Please read the comment before changing.

  home.sessionVariables = {
  };
}
