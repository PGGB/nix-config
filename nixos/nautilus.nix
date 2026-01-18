{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    nautilus
    adwaita-icon-theme
  ];

  services.gvfs.enable = true;

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "ghostty";
  };
}
