{
  delib,
  constants,
  pkgs-unstable,
  ...
}:
delib.module {
  name = "dms.greeter";

  options = delib.singleEnableOption false;

  nixos.ifEnabled =
    let
      inherit (constants) username;
    in
    {
      services.displayManager.dms-greeter = {
        enable = true;
        package = pkgs-unstable.dms-shell;
        compositor.name = "niri";
        configHome = "/home/${username}";
      };
    };
}
