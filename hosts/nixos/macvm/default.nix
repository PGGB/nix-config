{
  delib,
  pkgs,
  ...
}:
delib.host {
  name = "macvm";
  system = "aarch64-linux";
  type = "desktop";
  features = [
    "cli"
    "gui"
  ];

  myconfig = {
    niri.enable = true;
    dux.enable = true;
    services.greetd.enable = true;

    programs._1password.enable = true;
  };

  nixos = {
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.kernelPackages = pkgs.linuxPackages_latest;

    networking.hostName = "nixos-macvm";
    services.xserver.videoDrivers = [ "vmware" ];
    virtualisation.vmware.guest.enable = true;

    system.stateVersion = "25.11";
  };

  home = {
    home.packages = with pkgs; [
      alacritty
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
      configFile."nixpkgs/config.nix".text = "{ allowUnfree = true; }";
    };

    services.polkit-gnome.enable = true;
    systemd.user.startServices = "sd-switch";

    wayland.windowManager.niri.settings._children = [
      {
        output = {
          _args = [ "Virtual-1" ];
          scale = 2.0;
        };
      }
    ];
  };
}
