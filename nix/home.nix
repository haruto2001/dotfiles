{ username, homeDirectory, ... }:

{
  imports = [
    ./modules/cli.nix
  ];

  home.username = username;
  home.homeDirectory = homeDirectory;

  home.stateVersion = "25.11"; # Please read the comment before changing.

  home.sessionVariables = {
  };
}
