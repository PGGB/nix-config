{ delib, ... }:
delib.module {
  name = "noctalia";

  options = delib.singleEnableOption false;

  home.ifEnabled = {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;

      settings = {
        theme.builtin = "Catppuccin";

        backdrop.enabled = true;

        bar.default = {
          background_opacity = 0.7;
          widget_spacing = 10;
          dead_zone.actions = {
            scroll_down = "workspace-switch next";
            scroll_up = "workspace-switch prev";
          };
        };

        brightness.enable_ddcutil = true;
        location.auto_locate = true;
        osd.background_opacity = 0.7;
        shell.greeter_sync.auto_sync = true;
      };
    };
  };
}
