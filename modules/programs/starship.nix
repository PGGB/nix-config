{
  delib,
  pkgs,
  lib,
  host,
  ...
}:
delib.module {
  name = "programs.starship";

  options = delib.singleEnableOption false;

  home.ifEnabled = {
    programs.starship = {
      enable = true;
      enableFishIntegration = false;

      settings = lib.mkMerge [
        (fromTOML (builtins.readFile "${pkgs.starship}/share/starship/presets/pure-preset.toml"))
      ];
    };
  };
}
