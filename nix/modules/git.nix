{ ... }:

{
  programs.git = {
    enable = true;

    ignores = [
      ".env"
      "*.key"
      "*.pem"

      ".DS_Store"

      ".vscode/"
      ".idea/"

      "*.log"
      "*.temp"
      "*.tmp"

      ".nfs*"
      ".direnv/"
      "node_modules/"
      "__pycache__/"
      "*.swp"
    ];

    includes = [
      { path = "~/.gitconfig.local"; }
    ];

    extraConfig = {
      init.defaultBranch = "main";
      push.default = "current";
      fetch.prune = true;
      merge.conflictStyle = "zdiff3";
      diff.algorithm = "histogram";
      core.editor = "nvim";
    };
  };
}
