{ pkgs, vars, ... }:
{
  imports = [
    ./helix.nix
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
      prompt.theme = "damoekri";
    };
  };

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Daniel Nagel";
        email = "grizzlyschaf@gmail.com";
      };
    };
  };

  programs.ssh =
    let
      onePassPath =
        if vars.type == "nixos" then
          "~/.1password/agent.sock"
        else
          "~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock";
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
