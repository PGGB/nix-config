{
  delib,
  inputs,
  pkgs,
  ...
}:
delib.host {
  name = "nixos";
  system = "x86_64-linux";
  type = "desktop";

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

    users.users.danieln = {
      isNormalUser = true;
      extraGroups = [
        "i2c"
        "samba"
        "wheel"
        "networkmanager"
      ];
    };

    programs.steam = {
      enable = true;
      protontricks.enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      extraPackages = [ pkgs.libsecret ];
    };

    programs.gamescope = {
      enable = true;
      capSysNice = false;
    };

    environment.systemPackages = with pkgs; [
      easyeffects
      ddcutil
      sgdboop
      mangohud
      via
    ];

    virtualisation.waydroid.enable = true;

    programs._1password.enable = true;
    programs._1password-gui = {
      enable = true;
      polkitPolicyOwners = [ "danieln" ];
    };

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
      '';
    };

    system.stateVersion = "25.11";
  };

  home = {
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

    services.polkit-gnome.enable = true;
    services.swayidle.enable = true;

    systemd.user.startServices = "sd-switch";

    # programs.niri.settings = {
    #   outputs."DP-2" = {
    #     mode.width = 3840;
    #     mode.height = 1600;
    #     scale = 1.25;
    #     variable-refresh-rate = "on-demand";
    #   };

    #   spawn-at-startup = [
    #     {
    #       argv = [
    #         "steam"
    #         "-silent"
    #       ];
    #     }
    #     {
    #       argv = [
    #         "vesktop"
    #         "-m"
    #       ];
    #     }
    #   ];

    #   window-rules = [
    #     {
    #       matches = [ { app-id = "^steam_app_.*"; } ];
    #       open-floating = true;
    #       variable-refresh-rate = true;
    #     }
    #     {
    #       matches = [ { app-id = "ffxiv_dx11.exe"; } ];
    #       open-fullscreen = true;
    #       open-floating = true;
    #       open-focused = true;
    #       variable-refresh-rate = true;
    #     }
    #     {
    #       matches = [
    #         {
    #           app-id = "steam";
    #           title = "^notificationtoasts_\\d+_desktop$";
    #         }
    #       ];
    #       default-floating-position = {
    #         x = 10;
    #         y = 10;
    #         relative-to = "bottom-right";
    #       };
    #       open-focused = false;
    #     }
    #   ];
    # };
  };
}
