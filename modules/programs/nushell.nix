{
  delib,
  host,
  lib,
  ...
}:
delib.module {
  name = "programs.nushell";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled =
    { myconfig, ... }:
    {
      programs.nushell = {
        enable = true;
        settings = {
          show_banner = false;
        };
        extraConfig = lib.optionalString myconfig.programs.devenv.enable ''
          source "~/.cache/devenv/hook.nu"
        '';
      };
    };
}
