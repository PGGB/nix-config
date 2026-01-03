{ pkgs, ... }:
{
  home.packages = with pkgs; [
    just
  ];

  programs.git.enable = true;
  programs.lazygit.enable = true;
  programs.helix.enable = true;
  programs.btop.enable = true;
}
