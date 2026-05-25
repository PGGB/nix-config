{ delib, host, ... }:
delib.module {
  name = "programs.zsh";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      shellAliases = {
        ".." = "cd ..";
        "cat" = "bat";
        "ls" = "eza";
      };

      history.size = 10000;
      history.ignoreAllDups = true;
      history.path = "$HOME/.zsh_history";

      prezto = {
        enable = true;
      };
    };

    programs.bash = {
      enable = true;
      initExtra = ''
        if ! [ "$TERM" = "dumb" ] && [ -z "$BASH_EXECUTION_STRING" ]; then
          exec zsh
        fi
      '';
    };

    programs.nix-your-shell = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
