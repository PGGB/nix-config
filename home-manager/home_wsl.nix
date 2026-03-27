{
  pkgs,
  vars,
  ...
}:
{
  imports = [
    ../modules/cli.nix
  ];

  home = {
    username = vars.user;
    homeDirectory = "/home/${vars.user}";
  };

  home.packages = with pkgs; [
    zellij
    wsl-open
  ];

  programs.home-manager.enable = true;

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "25.11";
}
