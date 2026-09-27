{
  delib,
  inputs,
  pkgs-unstable,
  homeManagerUser,
  ...
}:
delib.module {
  name = "dms.greeter";

  options = delib.singleEnableOption false;

  nixos.always = {
    disabledModules = [ "services/display-managers/dms-greeter.nix" ];
    imports = [ (inputs.nixpkgs-unstable + "/nixos/modules/services/display-managers/dms-greeter.nix") ];
  };

  nixos.ifEnabled = {
    services.displayManager.dms-greeter = {
      enable = true;
      package = pkgs-unstable.dms-greeter;
      compositor.name = "niri";
      configHome = "/home/${homeManagerUser}";
    };
  };
}
