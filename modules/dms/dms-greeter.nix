{
  delib,
  pkgs-unstable,
  homeManagerUser,
  ...
}:
delib.module {
  name = "dms.greeter";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    services.displayManager.dms-greeter = {
      enable = true;
      package = pkgs-unstable.dms-shell;
      compositor.name = "niri";
      configHome = "/home/${homeManagerUser}";
    };
  };
}
