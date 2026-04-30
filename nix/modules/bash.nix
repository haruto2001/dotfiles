{ config, pkgs, lib, ... }:

{
  config = lib.mkIf pkgs.stdenv.isLinux {
    programs.bash = {
      enable = true;
      historyControl = [ "ignoredups" "ignorespace" ];
      historyFile = "${config.xdg.dataHome}/bash/history";
      historyFileSize = 100000;
      historySize = 100000;
    };
  };
}
