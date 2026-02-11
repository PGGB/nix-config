{
  lib,
  vars,
  pkgs,
  ...
}:
{
  programs.ghostty = lib.mkMerge [
    {
      enable = true;
      enableZshIntegration = true;

      settings = {
        theme = "Catppuccin Frappe";
        command = "sh -cl 'exec ${lib.getExe pkgs.nushell}'";
      };
    }
    (lib.mkIf (vars.type == "nixos") {
      settings = {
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
    (lib.mkIf (vars.type == "darwin") {
      package = pkgs.ghostty-bin;
      settings = {
        font-family = "Uiua386";
        font-size = 18;

        macos-titlebar-style = "hidden";
        window-padding-x = 10;
        window-padding-y = 10;
      };
    })
  ];
}
