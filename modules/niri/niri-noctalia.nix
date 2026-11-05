{
  delib,
  config,
  ...
}:
delib.module {
  name = "niri.noctalia";

  options = delib.singleEnableOption (config.myconfig.niri.enable && config.myconfig.noctalia.enable);

  home.ifEnabled = {
    wayland.windowManager.niri.settings = {
      _children = [
        {
          layer-rule._children = [
            {
              match._props = {
                namespace = "^noctalia-backdrop";
              };
            }
            { place-within-backdrop = true; }
          ];
        }
        {
          window-rule._children = [
            {
              match._props = {
                app-id = "dev.noctalia.Noctalia";
              };
            }
            { open-floating = true; }
          ];
        }
      ];
      binds = {
        "Mod+Alt+L".spawn = [
          "noctalia"
          "msg"
          "session"
          "lock"
        ];
        "XF86AudioRaiseVolume" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "volume-up"
            "10"
          ];
        };
        "XF86AudioLowerVolume" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "volume-down"
            "10"
          ];
        };
        "XF86AudioMute" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "volume-mute"
          ];
        };
        "XF86AudioMicMute" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "mic-mute"
          ];
        };
        "XF86AudioPlay" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "media"
            "toggle"
          ];
        };
        "XF86AudioStop" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "media"
            "stop"
          ];
        };
        "XF86AudioPrev" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "media"
            "previous"
          ];
        };
        "XF86AudioNext" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "media"
            "next"
          ];
        };
        "XF86MonBrightnessUp" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "brightness-up"
            "10"
          ];
        };
        "XF86MonBrightnessDown" = {
          _props.allow-when-locked = true;
          spawn = [
            "noctalia"
            "msg"
            "brightness-down"
            "10"
          ];
        };
      };
    };
  };
}
