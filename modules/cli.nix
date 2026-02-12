{
  pkgs,
  vars,
  lib,
  ...
}:
{
  imports = [
    ./cli/helix.nix
  ];
  home.packages = with pkgs; [
    just
  ];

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

  programs.nushell = {
    enable = true;

    settings = {
      show_banner = false;
    };
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;

    # Replace with presets once the PR is merged
    # https://github.com/nix-community/home-manager/pull/8214
    settings = lib.mkMerge [
      (builtins.fromTOML (builtins.readFile "${pkgs.starship}/share/starship/presets/pure-preset.toml"))
    ];
  };

  programs.carapace = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
  };

  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    flags = [ "--disable-up-arrow" ];
  };

  programs.zoxide = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.nix-your-shell = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Daniel Nagel";
        email = "grizzlyschaf@gmail.com";
      };

      pull.rebase = true;
    };
  };

  programs.ssh =
    let
      onePassPath =
        if vars.type == "nixos" then
          "~/.1password/agent.sock"
        else
          ''"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"'';
    in
    {
      enable = true;
      enableDefaultConfig = false;

      matchBlocks."*" = {
        extraOptions = {
          IdentityAgent = onePassPath;
        };
      };
    };

  programs.lazygit.enable = true;
  programs.btop.enable = true;
  programs.bat.enable = true;
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
  };
}
