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
          font_weight = 400;
          scale = 1.25;
          widget_spacing = 10;
          dead_zone.actions = {
            scroll_down = "workspace-switch next";
            scroll_up = "workspace-switch prev";
          };

          start = [
            "launcher"
            "workspaces"
            "bar"
            "taskbar"
          ];
          center = [
            "clock"
            "date"
            "screenshot"
          ];
        };

        widget = {
          bar.type = "noctalia/umbriel-companion:bar";
          network.enabled = false;
          taskbar = {
            only_active_workspace = true;
            show_window_title = true;
          };
        };

        brightness.enable_ddcutil = true;
        location.auto_locate = true;
        osd.background_opacity = 0.7;

        shell = {
          font_family = "Ubuntu Sans";
          greeter_sync.auto_sync = true;
          umbriel_overview_close_on_launch_enabled = true;
          umbriel_overview_type_to_launch_enabled = true;
          animation.speed = 2.0;
        };

        plugins.enabled = [
          "noctalia/umbriel-companion"
        ];
      };
    };
  };
}
