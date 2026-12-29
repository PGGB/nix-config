{
  delib,
  pkgs,
  lib,
  host,
  homeManagerUser,
  ...
}:
delib.module {
  name = "programs.ghostty";

  options = delib.singleEnableOption host.guiFeatured;

  home.ifEnabled = {
    home.packages = [ pkgs.xdg-terminal-exec ];

    programs.ghostty = {
      enable = true;
      # On macOS, Home Manager's default `pkgs.ghostty` is Linux-only;
      # use the prebuilt macOS app in standalone home configs too.
      package = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin pkgs.ghostty-bin;
      settings = {
        command = lib.getExe pkgs.fish;
        adjust-cursor-thickness = "200%";
        notify-on-command-finish = "unfocused";
        notify-on-command-finish-action = "bell,notify";
        bell-features = "audio";
      };
    };
  };

  nixos.ifEnabled = {
    home-manager.users.${homeManagerUser}.programs.ghostty.settings = {
      font-family = "Uiua386";
      font-size = 14;
      window-decoration = false;
      right-click-action = "paste";
    };
  };

  darwin.ifEnabled = {
    home-manager.users.${homeManagerUser}.programs.ghostty = {
      package = lib.mkDefault pkgs.ghostty-bin;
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
