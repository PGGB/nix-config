{ pkgs, ... }:
{
  home.packages = with pkgs; [
    prismlauncher
    mcpelauncher-ui-qt
    ryubing
    cemu
  ];
}
