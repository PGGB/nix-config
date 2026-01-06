{
  pkgs,
  ...
}:
{
  imports = [
    ../modules/cli.nix
    ../modules/ghostty.nix
  ];

  home = {
    username = "danieln";
    homeDirectory = "/home/danieln";
  };

  home.packages = with pkgs; [
    cider-2
    librewolf
    vesktop
    zellij
    obsidian
    prismlauncher
    mcpelauncher-ui-qt
  ];

  programs.home-manager.enable = true;

  services.polkit-gnome.enable = true;
  services.swayidle.enable = true;

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "25.11";
}
