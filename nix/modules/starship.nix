{ pkgs, ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = pkgs.stdenv.isDarwin;
    enableBashIntegration = pkgs.stdenv.isLinux;
  };
}
