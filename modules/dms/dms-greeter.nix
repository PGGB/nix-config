{
  delib,
  inputs,
  constants,
  ...
}:
delib.module {
  name = "dms.greeter";

  options = delib.singleEnableOption false;

  nixos.always = {
    imports = [ inputs.dms.nixosModules.greeter ];
  };

  nixos.ifEnabled =
    let
      inherit (constants) username;
    in
    {
      programs.dank-material-shell.greeter = {
        enable = true;
        compositor.name = "niri";
        configHome = "/home/${username}";
      };
    };
}
