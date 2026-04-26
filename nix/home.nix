{ username, homeDirectory, ... }:

{
  imports = [
    ./modules/cli.nix
  ];

  home.username = "haruto";
  home.homeDirectory = "/Users/haruto";

  home.stateVersion = "25.11"; # Please read the comment before changing.

  home.sessionVariables = {
  };
}
