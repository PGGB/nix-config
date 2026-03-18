{ vars, ... }:
{
  imports = [
    ./common.nix
    ../desktop-tools.nix
  ];

  home-manager.users.${vars.user} = {

    programs.niri.settings = {
      outputs."DP-2" = {
        mode.width = 3840;
        mode.height = 1600;
        scale = 1.25;
        variable-refresh-rate = "on-demand";
      };

      spawn-at-startup = [
        {
          argv = [
            "steam"
            "-silent"
          ];
        }
        {
          argv = [
            "vesktop"
            "-m"
          ];
        }
      ];
      window-rules = [
        # Steam Games
        {
          matches = [
            { app-id = "^steam_app_.*"; }
          ];

          open-floating = true;
          variable-refresh-rate = true;
        }
        # Final Fantasy XIV
        {
          matches = [
            { app-id = "ffxiv_dx11.exe"; }
          ];

          open-fullscreen = true;
          open-floating = true;
          open-focused = true;
          variable-refresh-rate = true;
        }
        # Steam notifications
        {
          matches = [
            {
              app-id = "steam";
              title = "^notificationtoasts_\\d+_desktop$";
            }
          ];
          default-floating-position = {
            x = 10;
            y = 10;
            relative-to = "bottom-right";
          };
          open-focused = false;
        }
      ];
    };
  };
}
