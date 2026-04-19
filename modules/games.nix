{
  delib,
  pkgs,
  config,
  host,
  constants,
  moduleSystem,
  ...
}:
let
  inherit (constants) username;
  hm-lib = if moduleSystem == "home" then config.lib else config.home-manager.users.${username}.lib;
in
delib.module {
  name = "games";

  options = delib.singleEnableOption host.gamesFeatured;

  home.ifEnabled = {
    home.packages = with pkgs; [
      prismlauncher
      mcpelauncher-ui-qt
      ryubing
      cemu
      xivlauncher
    ];

    xdg.configFile."Ryujinx".source = hm-lib.file.mkOutOfStoreSymlink "/mnt/crucial/Switch/Ryujinx";

    programs.lutris.enable = true;
  };
}
