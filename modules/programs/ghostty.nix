{
  delib,
  pkgs,
  lib,
  host,
  constants,
  ...
}:
delib.module {
  name = "programs.ghostty";

  options = delib.singleEnableOption host.guiFeatured;

  home.ifEnabled = {
    home.packages = [ pkgs.xdg-terminal-exec ];

    programs.ghostty = {
      enable = true;
      settings = {
        command = lib.getExe pkgs.fish;
        adjust-cursor-thickness = "200%";
      };
    };
  };

  nixos.ifEnabled = {
    home-manager.users.${constants.username}.programs.ghostty.settings = {
      font-family = "Uiua386";
      font-size = 14;
      window-decoration = false;
      right-click-action = "paste";
    };
  };

  darwin.ifEnabled = {
    home-manager.users.${constants.username}.programs.ghostty = {
      package = pkgs.ghostty-bin;
      settings = {
        font-family = "Uiua386";
        font-size = 18;
        # macos-titlebar-style = "hidden";
        window-padding-x = 10;
        window-padding-y = 10;

        background-opacity = 0.7;
        background-blur = "macos-glass-regular";
        background-opacity-cells = true;
      };
    };
  };
}
