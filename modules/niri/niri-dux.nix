{
  delib,
  config,
  ...
}:
delib.module {
  name = "niri.dux";

  options = delib.singleEnableOption (config.myconfig.niri.enable && config.myconfig.dux.enable);

  home.ifEnabled = {
    wayland.windowManager.niri.settings = {
      _children = [
        {
          layer-rule._children = [
            {
              match._props = {
                namespace = "dms:blurwallpaper";
              };
            }
            { place-within-backdrop = true; }
          ];
        }
        {
          window-rule._children = [
            {
              match._props = {
                app-id = "org.quickshell$";
              };
            }
            { open-floating = true; }
          ];
        }
      ];
      binds = {
        "Mod+Alt+L".spawn = [
          "dms"
          "ipc"
          "call"
          "lock"
          "lock"
        ];
        "XF86AudioRaiseVolume" = {
          _props.allow-when-locked = true;
          spawn = [
            "dms"
            "ipc"
            "call"
            "audio"
            "increment"
            "10"
          ];
        };
        "XF86AudioLowerVolume" = {
          _props.allow-when-locked = true;
          spawn = [
            "dms"
            "ipc"
            "call"
            "audio"
            "decrement"
            "10"
          ];
        };
        "XF86AudioMute" = {
          _props.allow-when-locked = true;
          spawn = [
            "dms"
            "ipc"
            "call"
            "audio"
            "mute"
          ];
        };
        "XF86AudioMicMute" = {
          _props.allow-when-locked = true;
          spawn = [
            "dms"
            "ipc"
            "call"
            "audio"
            "micmute"
          ];
        };
        "XF86AudioPlay" = {
          _props.allow-when-locked = true;
          spawn = [
            "dms"
            "ipc"
            "call"
            "mpris"
            "playPause"
          ];
        };
        "XF86AudioStop" = {
          _props.allow-when-locked = true;
          spawn = [
            "dms"
            "ipc"
            "call"
            "mpris"
            "stop"
          ];
        };
        "XF86AudioPrev" = {
          _props.allow-when-locked = true;
          spawn = [
            "dms"
            "ipc"
            "call"
            "mpris"
            "previous"
          ];
        };
        "XF86AudioNext" = {
          _props.allow-when-locked = true;
          spawn = [
            "dms"
            "ipc"
            "call"
            "mpris"
            "next"
          ];
        };
        "XF86MonBrightnessUp" = {
          _props.allow-when-locked = true;
          spawn = [
            "dms"
            "ipc"
            "call"
            "brightness"
            "increment"
            "10"
          ];
        };
        "XF86MonBrightnessDown" = {
          _props.allow-when-locked = true;
          spawn = [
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
  };
}
