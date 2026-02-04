{ pkgs, config, ... }:
{
  home.packages = with pkgs; [
    prismlauncher
    mcpelauncher-ui-qt
    ryubing
    cemu
    xivlauncher
  ];

  xdg.configFile."Ryujinx".source = config.lib.file.mkOutOfStoreSymlink "/mnt/crucial/Switch/Ryujinx";

  programs.lutris.enable = true;
}
