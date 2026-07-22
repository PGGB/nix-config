{ delib, host, ... }:
delib.module {
  name = "services.yabai";

  options.services.yabai = with delib; {
    enable = boolOption host.guiFeatured;
    sipDisabled = boolOption false;
  };

  darwin.ifEnabled = { cfg, ... }: {
    services.yabai = {
      enable = true;
      config = {
        external_bar = "all:34:0";
        insert_feedback_color = "0xffcad3f5";
        left_padding = 12;
        right_padding = 12;
        bottom_padding = 12;
        window_gap = 9;
        layout = "bsp";
        # if SIP is disabled we don't need it
        skip_window_focus_animation = !cfg.sipDisabled;
      };

      enableScriptingAddition = cfg.sipDisabled;

      extraConfig = ''
        # Focus the fullscreen window if available or first window instead on space change
        yabai -m signal --add event=space_changed \
            action="yabai -m query --windows --space $YABAI_SPACE_ID | \
              jq -e '[.[] | select(.\"has-focus\")] | length > 0' &> /dev/null || \
              (yabai -m query --windows --space $YABAI_SPACE_ID | \
                jq -r '([.[] | select(.\"has-fullscreen-zoom\" == true)] | first) // .[0] | .id' | \
                xargs yabai -m window --focus) &> /dev/null"

        # SketchyBar integration
        yabai -m signal --add event=space_changed action='sketchybar --trigger yabai_space_changed'
        yabai -m signal --add event=layout_change action='sketchybar --trigger yabai_layout_change'
        yabai -m signal --add event=display_changed action='sketchybar --trigger yabai_display_move'
        yabai -m signal --add event=window_created action='sketchybar --trigger yabai_window_created'
        yabai -m signal --add event=window_destroyed action='sketchybar --trigger yabai_window_destroyed YABAI_WINDOW_ID=$YABAI_WINDOW_ID'
        yabai -m signal --add event=window_minimized action='sketchybar --trigger yabai_window_minimized YABAI_WINDOW_ID=$YABAI_WINDOW_ID'
        yabai -m signal --add event=window_deminimized action='sketchybar --trigger yabai_window_deminimized YABAI_WINDOW_ID=$YABAI_WINDOW_ID'
        yabai -m signal --add app='^Ghostty$' event=window_created action='yabai -m space --layout bsp'
        yabai -m signal --add app='^Ghostty$' event=window_destroyed action='yabai -m space --layout bsp'

        # Window rules
        yabai -m rule --add app="^Finder$" manage=off
        yabai -m rule --add app="^System Settings$" manage=off
        yabai -m rule --add app="^Godot$" manage=off
      '';

    };
  };
}
