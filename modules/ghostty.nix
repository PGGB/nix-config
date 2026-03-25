{
  lib,
  vars,
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.xdg-terminal-exec ];

  programs.ghostty = lib.mkMerge [
    {
      enable = true;
      enableZshIntegration = true;

      settings = {
        theme = "Catppuccin Macchiato";
      };
    }
    (lib.mkIf (vars.type == "nixosConfigurations") {
      settings = {
        command = lib.getExe pkgs.nushell;

        font-family = "Uiua386";
        font-size = 14;

        window-decoration = false;
        right-click-action = "paste";

        keybind = [
          "ctrl+shift+n=unbind"
          "ctrl+shift+h=unbind"
          "ctrl+shift+j=unbind"
          "ctrl+shift+k=unbind"
          "ctrl+shift+l=unbind"
          "ctrl+shift+i=unbind"
          "ctrl+shift+o=unbind"
        ];
      };

    })
    (lib.mkIf (vars.type == "darwinConfigurations") {
      package = pkgs.ghostty-bin;
      settings = {
        command = "zsh -cl 'exec ${lib.getExe pkgs.nushell}'";

        font-family = "Uiua386";
        font-size = 18;

        macos-titlebar-style = "hidden";
        window-padding-x = 10;
        window-padding-y = 10;
      };
    })
  ];
}
