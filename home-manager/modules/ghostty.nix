{
  inputs,
  config,
  osConfig,
  lib,
  ...
}:
{
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      theme = "Catppuccin Frappe";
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
  };
}
