{ pkgs, ... }:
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
    };

    history.size = 10000;
    history.ignoreAllDups = true;
    history.path = "$HOME/.zsh_history";
  };

  programs.git.enable = true;
  programs.lazygit.enable = true;
  programs.btop.enable = true;
  programs.bat.enable = true;
  programs.eza.enable = true;
}
