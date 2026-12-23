{
  delib,
  pkgs,
  host,
  ...
}:
delib.module {
  name = "programs.cli-tools";

  options = delib.singleEnableOption host.cliFeatured;

  nixos.ifEnabled = {
    environment.systemPackages = with pkgs; [
      gcc
      gnumake
    ];
  };

  home.ifEnabled = {
    home.packages = with pkgs; [
      fd
      gh
      jq
      jujutsu
      just
      ripgrep
    ];

    programs.lazygit.enable = true;
    programs.btop.enable = true;
    programs.eza.enable = true;
  };
}
