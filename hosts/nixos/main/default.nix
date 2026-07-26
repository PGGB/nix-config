{
  delib,
  inputs,
  pkgs,
  pkgs-unstable,
  constants,
  ...
}:
delib.host {
  name = "nixos";
  system = "x86_64-linux";
  type = "desktop";
  features = [
    "cli"
    "gui"
    "games"
  ];

  myconfig = {
    niri.enable = true;
    dms.enable = true;
    dms.greeter.enable = true;

    programs._1password.enable = true;
    programs.rclone.enable = true;

    services.easyeffects.enable = true;
    services.samba.enable = true;
    services.flatpak.enable = true;
    services.sunshine.enable = true;

    services.syncthing = {
      enable = true;
      folders = {
        "/mnt/crucial/Switch/Ryujinx/bis" = {
          id = "switch_data";
          devices = [ "tower" ];
        };
      };
    };
  };

  nixos = {
    imports = [
      inputs.solaar.nixosModules.default
    ];

    hardware.i2c.enable = true;
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
    hardware.graphics.enable32Bit = true;
    hardware.enableRedistributableFirmware = true;
    hardware.wooting.enable = true;
    hardware.keyboard.qmk.enable = true;

    users.users.${constants.username} = {
      extraGroups = [
        "i2c"
        "samba"
      ];
    };

    environment.systemPackages = with pkgs; [
      ddcutil
      via
    ];

    virtualisation.waydroid.enable = true;

    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };

    services.mullvad-vpn = {
      enable = true;
      package = pkgs.mullvad-vpn;
    };

    services.resolved.enable = true;
    services.upower.enable = true;
    services.solaar.enable = true;

    networking.hostName = "nixos";
    networking.firewall.enable = true;
    networking.firewall.allowPing = true;
    networking.firewall.allowedUDPPorts = [
      7777
      27015
    ];

    services.udev = {
      packages = with pkgs; [ via ];
      extraRules = ''
        SUBSYSTEMS=="usb", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3003", TAG+="uaccess"
        ACTION=="add|change", SUBSYSTEM=="input", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3003", ENV{ID_INPUT_JOYSTICK}="0"
      '';
    };

    system.stateVersion = "25.11";
  };

  home = {
    home.packages = with pkgs; [
      pkgs-unstable.cider-2
      vesktop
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

    services.polkit-gnome.enable = true;
    services.swayidle.enable = true;

    systemd.user.startServices = "sd-switch";

    programs.niri.settings = {
      outputs."DP-2" = {
        mode.width = 3840;
        mode.height = 1600;
        scale = 1.25;
        variable-refresh-rate = "on-demand";
      };
    };
  };
}
