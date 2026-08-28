{
  delib,
  pkgs,
  homeconfig,
  host,
  ...
}:
delib.module {
  name = "games";

  options = delib.singleEnableOption host.gamesFeatured;

  home.ifEnabled = {
    home.packages = with pkgs; [
      prismlauncher
      openjdk
      mcpelauncher-ui-qt
      ryubing
      cemu
      xivlauncher
      olympus
      bolt-launcher
      bs-manager
    ];

    xdg.configFile."Ryujinx".source =
      homeconfig.lib.file.mkOutOfStoreSymlink "/mnt/crucial/Switch/Ryujinx";

    programs.lutris.enable = true;
  };
}
