{
  delib,
  pkgs-unstable,
  ...
}:
delib.module {
  name = "dms";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    programs.dms-shell = {
      enable = true;
      package = pkgs-unstable.dms-shell;
      quickshell.package = pkgs-unstable.quickshell;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
    };
  };
}
