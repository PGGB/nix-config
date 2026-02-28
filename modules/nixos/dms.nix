{ inputs, pkgs-unstable, ... }:
{
  imports = [
    inputs.dms.homeModules.dank-material-shell
    inputs.dms.homeModules.niri
  ];

  programs.dank-material-shell = {
    enable = true;
    dgop.package = pkgs-unstable.dgop;

    systemd = {
      enable = true; # Systemd service for auto-start
      restartIfChanged = true; # Auto-restart dms.service when dank-material-shell changes
    };

    niri.includes.enable = false;
  };

  programs.niri.settings = {
    layer-rules = [
      {
        matches = [ { namespace = "dms:blurwallpaper"; } ];
        place-within-backdrop = true;
      }
    ];

    window-rules = [
      # DMS windows floating
      {
        matches = [ { app-id = "org.quickshell$"; } ];
        open-floating = true;
      }
    ];

    binds = {
      # "Mod+Space".action.spawn = [
      #   "dms"
      #   "ipc"
      #   "call"
      #   "spotlight"
      #   "open"
      # ];

      "Mod+Alt+L".action.spawn = [
        "dms"
        "ipc"
        "call"
        "lock"
        "lock"
      ];

      "XF86AudioRaiseVolume" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "audio"
          "increment"
          "10"
        ];
      };
      "XF86AudioLowerVolume" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "audio"
          "decrement"
          "10"
        ];
      };
      "XF86AudioMute" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "audio"
          "mute"
        ];
      };
      "XF86AudioMicMute" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "audio"
          "micmute"
        ];
      };

      "XF86AudioPlay" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "mpris"
          "playPause"
        ];
      };
      "XF86AudioStop" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "mpris"
          "stop"
        ];
      };
      "XF86AudioPrev" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "mpris"
          "previous"
        ];
      };
      "XF86AudioNext" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "mpris"
          "next"
        ];
      };

      "XF86MonBrightnessUp" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "brightness"
          "increment"
          "10"
        ];
      };
      "XF86MonBrightnessDown" = {
        allow-when-locked = true;
        action.spawn = [
          "dms"
          "ipc"
          "call"
          "brightness"
          "decrement"
          "10"
        ];
      };
    };
  };
}
