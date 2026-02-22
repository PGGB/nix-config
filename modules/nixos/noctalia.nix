{
  lib,
  pkgs,
  inputs,
  vars,
  ...
}:
{
  home.packages = [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia-shell = {
    enable = true;
    systemd.enable = true;
    settings = {
      brightness.enableDdcSupport = true;

      colorSchemes = {
        darkMode = true;
        predefinedScheme = "Catppuccin";
      };

      dock.enabled = false;

      wallpaper = {
        overviewEnabled = true;
        randomEnabled = true;
        randomIntervalSec = 7200;
      };

      appLauncher = {
        terminalCommand = "ghostty -e";
      };

      location =
        let
          locationFile = ../../location;
        in
        {
          name =
            if builtins.pathExists locationFile then lib.strings.trim (builtins.readFile locationFile) else "";
        };

      bar = {
        widgets = {
          left = [
            {
              id = "Launcher";
            }
            {
              id = "Clock";
            }
            {
              id = "SystemMonitor";
            }
            {
              id = "ActiveWindow";
              showIcon = false;
              maxWidth = 300;
            }
          ];
          center = [
            {
              id = "Workspace";
            }
          ];
          right = [
            {
              id = "MediaMini";
            }
            {
              id = "Tray";
              drawerEnabled = false;
            }
            {
              id = "NotificationHistory";
            }
            {
              id = "Battery";
            }
            {
              id = "Volume";
            }
            {
              id = "Brightness";
            }
            {
              id = "ControlCenter";
            }
          ];
        };
      };
    };
  };

  home-manager.users.${vars.user} = {
    programs.niri.settings = {
      layer-rules = [
        # Noctalia - Blurred Overview Wallpaper
        {
          matches = [ { namespace = "^noctalia-overview*"; } ];
          place-within-backdrop = true;
        }
      ];

      binds = {
        "Mod+D".action.spawn = [
          "noctalia-shell"
          "ipc"
          "call"
          "launcher"
          "toggle"
        ];
      };
    };
  };
}
