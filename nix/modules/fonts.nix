{ pkgs, lib, ... }:

{
  config = lib.mkIf pkgs.stdenv.isDarwin {
    fonts.fontconfig.enable = true;

    home.packages = with pkgs; [
      udev-gothic-nf
    ];
  };
}
