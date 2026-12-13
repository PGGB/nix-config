{
  delib,
  pkgs,
  config,
  lib,
  moduleSystem,
  homeManagerUser,
  ...
}:
delib.module {
  name = "home-manager";

  myconfig.always.args.shared.homeconfig =
    if moduleSystem == "home" then config else config.home-manager.users.${homeManagerUser};

  nixos.always = {
    home-manager = {
      useUserPackages = true;
      useGlobalPkgs = true;
      backupFileExtension = "hm-backup";
      overwriteBackup = true;
    };
  };

  darwin.always = {
    home-manager = {
      useUserPackages = true;
      useGlobalPkgs = true;
      backupFileExtension = "hm-backup";
      overwriteBackup = true;
    };
  };

  home.always =
    let
      username = homeManagerUser;
    in
    {
      home = {
        inherit username;
        homeDirectory =
          if pkgs.stdenv.hostPlatform.isDarwin then lib.mkForce "/Users/${username}" else "/home/${username}";
        stateVersion = "25.11";

        sessionPath = [ "$HOME/.local/bin" ];
        sessionVariables = {
          COLORTERM = "truecolor";
        };

        pointerCursor = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
          enable = true;
          package = pkgs.rose-pine-cursor;
          name = "BreezeX-RosePine-Linux";
          size = 48;
          gtk.enable = true;
          x11.enable = true;
        };
      };

      programs.home-manager.enable = true;

      xdg = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        mimeApps = {
          enable = true;
          defaultApplicationPackages = with pkgs; [
            librewolf
            luciole
          ];
        };
        configFile = {
          "nixpkgs/config.nix".text = "{ allowUnfree = true; }";
        };
      };

      systemd.user.startServices = "sd-switch";
    };
}
