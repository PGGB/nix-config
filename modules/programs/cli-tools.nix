{
  delib,
  pkgs,
  host,
  ...
}:
delib.module {
  name = "cli-tools";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    home.packages = with pkgs; [
      just
      fd
      jq
      ripgrep
    ];

    programs.lazygit.enable = true;
    programs.btop.enable = true;
    programs.bat.enable = true;
    programs.eza = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
