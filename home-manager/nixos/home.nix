{
  pkgs,
  vars,
  ...
}:
{
  imports = [
    ../modules/cli.nix
    ../modules/ghostty.nix
    ../modules/noctalia.nix
  ];

  home = {
    username = vars.user;
    homeDirectory = "/home/${vars.user}";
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

  home.pointerCursor = {
    enable = true;
    package = pkgs.rose-pine-cursor;
    name = "BreezeX-RosePine-Linux";
    size = 48;
    gtk.enable = true;
    x11.enable = true;
  };

  programs.home-manager.enable = true;

  services.polkit-gnome.enable = true;
  services.swayidle.enable = true;

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "25.11";
}
