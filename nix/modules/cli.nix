{ pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    curl
    eza
    fd
    ghq
    jq
    ripgrep
    tree
    uv
    vim
    wget
  ] ++ lib.optionals pkgs.stdenv.isDarwin [
    sheldon
  ];

  programs.zoxide = {
    enable = true;
    enableZshIntegration = pkgs.stdenv.isDarwin;
    enableBashIntegration = pkgs.stdenv.isLinux;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = pkgs.stdenv.isDarwin;
    enableBashIntegration = pkgs.stdenv.isLinux;
  };

  programs.gh.enable = true;

  programs.bat.enable = true;

  programs.htop.enable = true;
}
