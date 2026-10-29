{
  delib,
  host,
  inputs,
  pkgs,
  moduleSystem,
  ...
}:
delib.module {
  name = "programs.monstar";

  options = delib.singleEnableOption (host.guiFeatured && moduleSystem == "nixos");

  home.ifEnabled = {
    home.packages = [
      inputs.monstar.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    xdg.configFile."monstar/config".text = ''
      font-family = Uiua386
      font-size = 14
      theme = Catppuccin Macchiato
      command = fish --login
      background-opacity = 0.9
      background-opacity-cells = true
      window-padding-x = 8
      window-padding-y = 6
      notify-on-command-finish = unfocused
      notify-on-command-finish-action = bell,notify
    '';
  };
}
