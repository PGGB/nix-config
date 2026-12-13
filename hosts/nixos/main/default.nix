{
  delib,
  pkgs,
  homeManagerUser,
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
    noctalia.enable = true;

    umbriel = {
      enable = true;
      settings = {
        output."DP-2" = {
          mode = "3840x1600@144";
          scale = 1.25;
          vrr = "fullscreen";
          tearing = true;
          direct_scanout = false;
        };
      };
    };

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
    hardware.i2c.enable = true;
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
    hardware.graphics.enable32Bit = true;
    hardware.enableRedistributableFirmware = true;
    hardware.keyboard.qmk.enable = true;

    users.users.${homeManagerUser} = {
      extraGroups = [
        "i2c"
        "samba"
      ];
    };

    environment.systemPackages = with pkgs; [
      ddcutil
      via
    ];

    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    services.mullvad-vpn = {
      enable = true;
      gui.enable = true;
    };

    services.resolved.enable = true;
    services.upower.enable = true;

    programs.solaar = {
      enable = true;
      userService.enable = true;
    };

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
      cider-2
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

    systemd.user.startServices = "sd-switch";

    wayland.windowManager.niri.settings._children = [
      {
        output = {
          _args = [ "DP-2" ];
          mode = "3840x1600";
          scale = 1.25;
          variable-refresh-rate._props.on-demand = true;
        };
      }
    ];
  };
}
