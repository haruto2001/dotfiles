{ username, homeDirectory, ... }:

{
  imports = [
    ./modules/macos.nix
  ];

  system.primaryUser = username;
  users.users.${username}.home = homeDirectory;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.enable = false;

  nixpkgs.config.allowUnfree = true;

  programs.zsh.enable = true;

  system.stateVersion = 6;

  homebrew.enable = true;

  homebrew.casks = [
    "1password"
    "arc"
    "cmux"
    "docker-desktop"
    "google-chrome"
    "google-japanese-ime"
    "karabiner-elements"
    "raycast"
    "slack"
    "zoom"
  ];
}
