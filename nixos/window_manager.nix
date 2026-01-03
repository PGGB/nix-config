{ pkgs, inputs, ... }:
{
  # Niri
  programs.niri.enable = true;

  environment.systemPackages = with pkgs; [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    rose-pine-cursor
    fuzzel
    xfce.thunar
    xwayland-satellite
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
