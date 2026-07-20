{
  delib,
  pkgs,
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
      enableZshIntegration = true;
      settings = {
        theme = "Catppuccin Macchiato";
        command = "zsh";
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
        macos-titlebar-style = "hidden";
        window-padding-x = 10;
        window-padding-y = 10;
      };
    };
  };
}
