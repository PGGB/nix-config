{
  delib,
  pkgs-unstable,
  host,
  ...
}:
delib.module {
  name = "programs.herdr";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    home.packages = [ pkgs-unstable.herdr ];
    xdg.configFile."herdr/config.toml".text = ''
      onboarding = false

      [terminal]
      default_shell = "fish"

      [keys]
      focus_pane_left = "ctrl+shift+h"
      focus_pane_down = "ctrl+shift+j"
      focus_pane_up = "ctrl+shift+k"
      focus_pane_right = "ctrl+shift+l"

      navigate_workspace_up = "k"
      navigate_workspace_down = "j"

      [ui]
      prompt_new_tab_name = false

      [ui.toast]
      delivery = "herdr"

      [ui.sound]
      enabled = false
    '';
  };
}
