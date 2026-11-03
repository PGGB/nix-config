{
  delib,
  inputs,
  pkgs-unstable,
  homeManagerUser,
  config,
  ...
}:
delib.module {
  name = "dux.greeter";

  options = delib.singleEnableOption config.myconfig.dux.enable;

  nixos.always = {
    disabledModules = [ "services/display-managers/dms-greeter.nix" ];
    imports = [
      (inputs.nixpkgs-unstable + "/nixos/modules/services/display-managers/dux-greeter.nix")
    ];
  };

  nixos.ifEnabled = {
    services.displayManager.dux-greeter = {
      enable = true;
      package = pkgs-unstable.dux-greeter;
      compositor.name = "niri";
      configHome = "/home/${homeManagerUser}";
    };
  };
}
