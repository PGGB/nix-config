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
    imports = [ inputs.dms-greeter.nixosModules.default ];
  };

  nixos.ifEnabled =
    let
      inherit (constants) username;
    in
    {
      programs.dms-greeter = {
        enable = true;
        compositor.name = "niri";
        configHome = "/home/${username}";
      };
    };
}
