{
  pkgs,
  vars,
  ...
}:
{
  imports = [
    ../modules/cli.nix
    ../modules/ghostty.nix
    ../modules/git.nix
    ../modules/nixos/dms.nix
    ../modules/nixos/librewolf.nix
    ../modules/nixos/games.nix
    ../modules/nixos/vicinae.nix
    ../modules/languages/javascript.nix
  ];

  home = {
    username = vars.user;
    homeDirectory = "/home/${vars.user}";
  };

  home.packages = with pkgs; [
    cider-2
    vesktop
    zellij
    obsidian
    alacritty
    qbittorrent
    prusa-slicer
    freecad
  ];

  home.pointerCursor = {
    enable = true;
    package = pkgs.rose-pine-cursor;
    name = "BreezeX-RosePine-Linux";
    size = 48;
    gtk.enable = true;
    x11.enable = true;
  };

  xdg = {
    mimeApps = {
      enable = true;
      defaultApplicationPackages = with pkgs; [
        librewolf
        file-roller
      ];
    };
    configFile = {
      "nixpkgs/config.nix".text = "{ allowUnfree = true; }";
    };
  };
  programs.home-manager.enable = true;

  services.polkit-gnome.enable = true;
  services.swayidle.enable = true;

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "25.11";
}
