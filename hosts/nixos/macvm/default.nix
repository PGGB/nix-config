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

    services.polkit-gnome.enable = true;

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
