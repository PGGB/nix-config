{ delib, host, ... }:
delib.module {
  name = "programs.zsh";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.zsh = {
      enable = true;
      # completion enabled via antidote
      enableCompletion = false;

      shellAliases = {
        ".." = "cd ..";
      };

      initContent = ''
        unsetopt path_dirs
      '';

      antidote = {
        enable = true;
        plugins = [
          "mattmc3/ez-compinit"

          "mattmc3/zephyr path:plugins/color"
          # "mattmc3/zephyr path:plugins/completion"
          # "mattmc3/zephyr path:plugins/compstyle"
          # "mattmc3/zephyr path:plugins/confd"
          "mattmc3/zephyr path:plugins/directory"
          "mattmc3/zephyr path:plugins/editor"
          "mattmc3/zephyr path:plugins/environment"
          "mattmc3/zephyr path:plugins/history"
          "mattmc3/zephyr path:plugins/homebrew"
          "mattmc3/zephyr path:plugins/macos"
          # "mattmc3/zephyr path:plugins/prompt"
          "mattmc3/zephyr path:plugins/utility"
          "mattmc3/zephyr path:plugins/zfunctions "

          "zdharma-continuum/fast-syntax-highlighting"
          "zsh-users/zsh-autosuggestions"
        ];
      };
    };

    programs.nix-your-shell = {
      enable = true;
      enableZshIntegration = true;
    };
  };

  nixos.ifEnabled = {
    environment.pathsToLink = [ "/share/zsh" ];
  };

  darwin.ifEnabled = {
    environment.pathsToLink = [ "/share/zsh" ];
  };
}
