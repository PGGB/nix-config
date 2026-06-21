{
  delib,
  pkgs,
  host,
  constants,
  ...
}:
delib.module {
  name = "programs.sketchybar";

  options = delib.singleEnableOption host.guiFeatured;

  darwin.ifEnabled = {
    # Add to systemPackages so yabai can send sketchybar signals
    environment.systemPackages = [ pkgs.sketchybar ];
    home-manager.users.${constants.username} = {
      programs.sketchybar = {
        enable = true;
        configType = "lua";

        extraPackages = with pkgs; [
          jq
          yabai
        ];

        config = {
          source = ./config;
          recursive = true;
        };
      };

      home.packages = with pkgs; [ sketchybar-app-font ];
      xdg.configFile = {
        "sketchybar/helpers/icon_map.lua".source =
          "${pkgs.sketchybar-app-font}/lib/sketchybar-app-font/icon_map.lua";
      };
    };
  };
}
