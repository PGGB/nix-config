{
  delib,
  pkgs,
  lib,
  host,
  ...
}:
delib.module {
  name = "programs.starship";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.starship = {
      enable = true;
      enableZshIntegration = true;
      enableNushellIntegration = true;

      settings = lib.mkMerge [
        (builtins.fromTOML (builtins.readFile "${pkgs.starship}/share/starship/presets/pure-preset.toml"))
      ];
    };
  };
}
