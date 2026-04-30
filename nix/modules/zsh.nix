{ config, pkgs, lib, ... }:

{
  config = lib.mkIf pkgs.stdenv.isDarwin {
    programs.zsh = {
      enable = true;
      enableCompletion = false;

      history = {
        path = "${config.xdg.dataHome}/zsh/history";
        size = 100000;
        save = 100000;
        ignoreDups = true;
        ignoreSpace = true;
        expireDuplicatesFirst = true;
        extended = true;
      };

      setOptions = [
        "HIST_IGNORE_DUPS"
        "HIST_REDUCE_BLANKS"
        "SHARE_HISTORY"
        "NO_BEEP"
      ];

      initContent = ''
        eval "$(sheldon source)"
      '';
    };
  };
}
