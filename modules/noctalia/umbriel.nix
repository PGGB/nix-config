{ delib, pkgs, ... }:
let
  tomlFormat = pkgs.formats.toml { };
in
delib.module {
  name = "umbriel";

  options.umbriel = with delib; {
    enable = boolOption false;
    settings = attrsOption { };
  };

  nixos.ifEnabled = {
    programs.umbriel.enable = true;
  };

  home.ifEnabled =
    { cfg, ... }:
    let
      settings = {
        # Adapted from https://github.com/noctalia-dev/umbriel/blob/main/examples/config.toml
        # Config reference at https://docs.noctalia.dev/umbriel/configuration/
        include.optional.files = [ "~/.config/umbriel/optional.toml" ];

        general = {
          xwayland_native_resolution = true;
          show_cheatsheet = false;
        };

        input = {
          mouse.accel_profile = "flat";
          cursor.size = 48;
          # skip prompt for X11 desktop input (Steam controller)
          x11_input_allow = true;
        };

        animation = {
          overview.curve = "spring:1,2000";
        };

        # Set the default window width in scrolling layout to half monitor
        layout.scrolling.default_extent_fraction = 0.5;

        # ======================================================================
        # Keybinds
        # Defining this table replaces the built-in bind set, so every active bind that
        # should remain available is listed here.
        # Syntax: https://docs.noctalia.dev/umbriel/keybinds/
        # Actions: https://docs.noctalia.dev/umbriel/actions/
        keybinds = {
          # Applications and session
          "Mod+Return" = {
            action = "spawn monstar";
            repeat = false;
          };
          # "Mod" = "spawn noctalia msg panel-toggle launcher";
          "Mod+Q" = {
            action = "window-close";
            repeat = false;
          };
          "Mod+Escape" = "session-quit";
          "Mod+Shift+Escape" = {
            action = "shortcuts-inhibit-toggle";
            allow_when_inhibited = true;
            repeat = false;
          };

          # Media, volume and brightness keys from any input device, routed through the
          # Noctalia shell so its OSDs show. Safe while the session is locked.
          # https://docs.noctalia.dev/noctalia/compositor-settings/umbriel
          "XF86AudioRaiseVolume" = {
            action = "spawn noctalia msg volume-up";
            allow_when_locked = true;
          };
          "XF86AudioLowerVolume" = {
            action = "spawn noctalia msg volume-down";
            allow_when_locked = true;
          };
          "XF86AudioMute" = {
            action = "spawn noctalia msg volume-mute";
            allow_when_locked = true;
            repeat = false;
          };
          "XF86AudioPlay" = {
            action = "spawn noctalia msg media toggle";
            allow_when_locked = true;
            repeat = false;
          };
          "XF86AudioNext" = {
            action = "spawn noctalia msg media next";
            allow_when_locked = true;
          };
          "XF86AudioPrev" = {
            action = "spawn noctalia msg media previous";
            allow_when_locked = true;
          };
          "XF86MonBrightnessUp" = {
            action = "spawn noctalia msg brightness-up";
            allow_when_locked = true;
          };
          "XF86MonBrightnessDown" = {
            action = "spawn noctalia msg brightness-down";
            allow_when_locked = true;
          };

          # Focus and movement
          "Mod+Left" = "window-focus-left";
          "Mod+Down" = "window-focus-down";
          "Mod+Up" = "window-focus-up";
          "Mod+Right" = "window-focus-right";
          "Mod+H" = "window-focus-left";
          "Mod+J" = "window-focus-down";
          "Mod+K" = "window-focus-up";
          "Mod+L" = "window-focus-right";
          "Mod+F1" = "window-focus-next";
          "Mod+Shift+Left" = "column-move-left";
          "Mod+Shift+Down" = "window-move-down";
          "Mod+Shift+Up" = "window-move-up";
          "Mod+Shift+Right" = "column-move-right";
          "Mod+Shift+H" = "column-move-left";
          "Mod+Shift+J" = "window-move-down";
          "Mod+Shift+K" = "window-move-up";
          "Mod+Shift+L" = "column-move-right";
          "Mod+C" = "column-center";

          # Window state and layout
          "Mod+T" = {
            action = "window-toggle-floating";
            repeat = false;
          };
          "Mod+Shift+T" = {
            action = "window-focus-switch-floating";
            repeat = false;
          };
          "Mod+P" = {
            action = "window-toggle-pinned";
            repeat = false;
          };
          "Mod+M" = {
            action = "window-toggle-maximize-to-edges";
            repeat = false;
          };
          "Mod+F" = {
            action = "window-toggle-fullscreen";
            repeat = false;
          };
          "Mod+Ctrl+F" = {
            action = "window-toggle-maximize";
            repeat = false;
          };
          "Mod+Alt+F" = {
            action = "window-toggle-windowed-fullscreen";
            repeat = false;
          };
          "Mod+R" = "window-cycle-primary-extent";
          "Mod+Shift+R" = "window-cycle-primary-extent-back";
          "Mod+Minus" = "window-modify-primary-extent -0.02";
          "Mod+Equal" = "window-modify-primary-extent +0.02";
          "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
          "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
          "Mod+Comma" = "window-consume-left";
          "Mod+Period" = "window-consume-right";
          "Mod+Ctrl+Comma" = "window-consume-from-left";
          "Mod+Ctrl+Period" = "window-consume-from-right";
          # Needs layout.mode = "dwindle".
          "Mod+Alt+T" = "layout-toggle-split";
          "Mod+W" = {
            action = "column-toggle-tabbed";
            repeat = false;
          };
          "Mod+Alt+Right" = "column-focus-tab-next";
          "Mod+Alt+Left" = "column-focus-tab-previous";
          "Mod+WheelUp" = "window-focus-left";
          "Mod+WheelDown" = "window-focus-right";
          # Magnify the output under the pointer, following it.
          "Mod+Ctrl+WheelUp" = "zoom-in";
          "Mod+Ctrl+WheelDown" = "zoom-out";
          "Mod" = {
            action = "overview-toggle";
            repeat = false;
          };

          # Workspaces
          "Mod+1" = "workspace-switch --index 1";
          "Mod+2" = "workspace-switch --index 2";
          "Mod+3" = "workspace-switch --index 3";
          "Mod+4" = "workspace-switch --index 4";
          "Mod+5" = "workspace-switch --index 5";
          "Mod+6" = "workspace-switch --index 6";
          "Mod+7" = "workspace-switch --index 7";
          "Mod+8" = "workspace-switch --index 8";
          "Mod+9" = "workspace-switch --index 9";
          "Mod+Shift+1" = "window-move-to-workspace --index 1";
          "Mod+Shift+2" = "window-move-to-workspace --index 2";
          "Mod+Shift+3" = "window-move-to-workspace --index 3";
          "Mod+Shift+4" = "window-move-to-workspace --index 4";
          "Mod+Shift+5" = "window-move-to-workspace --index 5";
          "Mod+Shift+6" = "window-move-to-workspace --index 6";
          "Mod+Shift+7" = "window-move-to-workspace --index 7";
          "Mod+Shift+8" = "window-move-to-workspace --index 8";
          "Mod+Shift+9" = "window-move-to-workspace --index 9";
          "Mod+U" = "workspace-next";
          "Mod+I" = "workspace-previous";
          "Mod+Shift+U" = "window-move-to-workspace-next";
          "Mod+Shift+I" = "window-move-to-workspace-previous";

          # Scratchpad
          "Mod+Shift+Space" = {
            action = "window-move-to-scratchpad";
            repeat = false;
          };
          "Mod+Space" = "scratchpad-toggle";
          "Mod+Ctrl+Space" = {
            action = "window-restore-from-scratchpad";
            repeat = false;
          };
          "Mod+Tab" = "scratchpad-focus-next";

          # Window switcher
          "Alt+Tab" = "spawn noctalia msg window-switcher hold";
          "Alt+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";

          # Screenshots
          "Mod+S" = "spawn noctalia msg screenshot-region";
          "Mod+Shift+S" = "spawn noctalia msg screenshot-window";
        };

        # ======================================================================
        # Window rules
        # Rules combine in order, with later values overriding earlier ones.
        # https://docs.noctalia.dev/umbriel/window-rules/
        window_rule = [
          # Blur windows over the cached wallpaper blur. Set blur_optimized = false to
          # include overlapping windows behind them, at a GPU cost on every frame that
          # moves anything behind them.
          {
            blur = true;
          }
          {
            match.app_id = "^dev.noctalia.Noctalia$";
            default_floating = true;
            default_floating_size_px = {
              width = 1020;
              height = 900;
            };
          }
          {
            match.app_id = "^dev.noctalia.UmbrielSharePicker$";
            default_floating = true;
            default_floating_size_px = {
              width = 800;
              height = 600;
            };
          }
          {
            match.app_id = "^dev.noctalia.UmbrielShortcuts$";
            default_floating = true;
            default_floating_size_px = {
              width = 940;
              height = 640;
            };
          }
          {
            match.title = "^(Picture-in-Picture|Picture in picture)$";
            default_floating = true;
            default_pinned = true;
            default_maximize = false;
            default_position = {
              x = 20;
              y = 20;
              anchor = "bottom_right";
            };
          }
          {
            match.title = "^notificationtoasts_.+_desktop";
            default_position = {
              x = 0;
              y = 0;
              anchor = "bottom_right";
            };
            default_focused = false;
            default_pinned = true;
          }
          {
            match.app_id = "^steam$";
            border_width = 0;
            corner_radius = 0;
            shadow = false;
          }
          {
            match.app_id = "^steam$";
            match.title = "[Bb]ig [Pp]icture";
            default_output = "sunshine";
            default_fullscreen = true;
          }
          {
            match.app_id = "^steam_app_";
            vrr = "always";
            tearing = true;
            default_output = "sunshine";
          }
          {
            match.content_type = "game";
            vrr = "always";
            tearing = true;
          }
          {
            match.app_id = "^1password$";
            block_capture = true;
          }
          # Give scratchpad windows their own border colors.
          {
            match.is_scratchpad = true;
            border_color_focused = "#E5C07BFF";
            border_color_unfocused = "#5C4A2AFF";
          }
          # Frame the window being screencast; viewers never see the frame.
          {
            match.is_cast_target = true;
            border_color_focused = "#40C057FF";
            border_color_unfocused = "#40C057FF";
          }
        ];

        # ======================================================================
        # Layer rules
        # https://docs.noctalia.dev/umbriel/layer-rules/
        layer_rule = [
          {
            match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
            blur = true;
            blur_ignore_alpha = 0.4;
            blur_popups = true;
          }
          # Panels, the dock, notifications and OSDs open over windows, so they blur the
          # live content behind them. The bar and desktop widgets sit on the wallpaper and
          # keep the cached wallpaper blur.
          {
            match.namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
            blur_optimized = false;
          }
          # Darken the output below a launcher while it is visible.
          # https://docs.noctalia.dev/umbriel/window-rules-appearance/#dim-behind
          {
            match.namespace = "^vicinae$";
            dim_behind = 0.5;
          }
          # Window rules accept dim_behind too.
          # Keep notifications visible locally but absent from screenshots and recordings.
          # https://docs.noctalia.dev/umbriel/layer-rules/#hide-a-layer-from-screenshots
          {
            match.namespace = "^noctalia-notification$";
            block_capture = true;
          }
        ];

        hot_corners.top_left = {
          enabled = true;
          delay_ms = 150;
          action = "overview-open";
        };
      }
      // cfg.settings;

      configFile = tomlFormat.generate "umbriel-config.toml" settings;
    in
    {
      xdg.configFile."umbriel/config.toml".source =
        pkgs.runCommandLocal "umbriel-config.toml"
          {
            nativeBuildInputs = [ pkgs.umbriel ];
          }
          ''
            umbriel config validate -c ${configFile}
            cp ${configFile} $out
          '';
    };
}
