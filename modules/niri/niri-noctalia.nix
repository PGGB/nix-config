{
  delib,
  config,
  ...
}:
delib.module {
  name = "niri.noctalia";

  options = delib.singleEnableOption (config.myconfig.niri.enable && config.myconfig.noctalia.enable);

  home.ifEnabled = {
    programs.niri.settings = {
      layer-rules = [
        {
          matches = [ { namespace = "^noctalia-backdrop"; } ];
          place-within-backdrop = true;
        }
      ];
      window-rules = [
        {
          matches = [ { app-id = "dev.noctalia.Noctalia"; } ];
          open-floating = true;
        }
      ];
      binds = {
        "Mod+Alt+L".action.spawn = [
          "noctalia"
          "msg"
          "session"
          "lock"
        ];
        "XF86AudioRaiseVolume" = {
          allow-when-locked = true;
          action.spawn = [
            "noctalia"
            "msg"
            "volume-up"
            "10"
          ];
        };
        "XF86AudioLowerVolume" = {
          allow-when-locked = true;
          action.spawn = [
            "noctalia"
            "msg"
            "volume-down"
            "10"
          ];
        };
        "XF86AudioMute" = {
          allow-when-locked = true;
          action.spawn = [
            "noctalia"
            "msg"
            "volume-mute"
          ];
        };
        "XF86AudioMicMute" = {
          allow-when-locked = true;
          action.spawn = [
            "noctalia"
            "msg"
            "mic-mute"
          ];
        };
        "XF86AudioPlay" = {
          allow-when-locked = true;
          action.spawn = [
            "noctalia"
            "msg"
            "media"
            "toggle"
          ];
        };
        "XF86AudioStop" = {
          allow-when-locked = true;
          action.spawn = [
            "noctalia"
            "msg"
            "media"
            "stop"
          ];
        };
        "XF86AudioPrev" = {
          allow-when-locked = true;
          action.spawn = [
            "noctalia"
            "msg"
            "media"
            "previous"
          ];
        };
        "XF86AudioNext" = {
          allow-when-locked = true;
          action.spawn = [
            "noctalia"
            "msg"
            "media"
            "next"
          ];
        };
        "XF86MonBrightnessUp" = {
          allow-when-locked = true;
          action.spawn = [
            "noctalia"
            "msg"
            "brightness-up"
            "10"
          ];
        };
        "XF86MonBrightnessDown" = {
          allow-when-locked = true;
          action.spawn = [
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
