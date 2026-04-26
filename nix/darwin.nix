{ ... }:

{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.zsh.enable = true;

  system.stateVersion = 6;

  homebrew.enable = true;

  homebrew.casks = [
    "1password"
    "arc"
    "docker"
    "google-chrome"
    "google-japanese-ime"
    "karabiner-elements"
    "raycast"
    "slack"
    "zoom"
  ];
}
