{ config, ... }

{
  programs.bash = {
    enable = true;
    enableCompletion = true;

    historyFile = "${config.home.homeDirectory}/.bash_history";
    historySize = 100000;
    historyFileSize = 100000;

    historyControl = [
      "ignoredups"
      "ignorespace"
      "erasedups"
    ];

    initExtract = ''
      shopt -s histappend
      shopt -s cmdhist

      PROMPT_COMMAND="history -a; history -c; history -r"
    '';
  };
}
