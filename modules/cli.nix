{
  pkgs,
  ...
}:
{
  imports = [
    # Shell
    ./cli/zsh.nix
    ./cli/nushell.nix
    ./cli/starship.nix
    ./cli/carapace.nix
    ./cli/atuin.nix
    # Tools
    ./cli/helix.nix
    ./cli/zoxide.nix
    ./cli/git.nix
    ./cli/ssh.nix
    ./cli/fzf.nix
    ./cli/television.nix
    ./cli/zellij.nix
  ];

  home.packages = with pkgs; [
    just
    fd
  ];

  programs.lazygit.enable = true;
  programs.btop.enable = true;
  programs.bat.enable = true;
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
  };
}
