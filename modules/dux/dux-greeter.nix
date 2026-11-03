{
  delib,
  homeManagerUser,
  config,
  ...
}:
delib.module {
  name = "dux.greeter";

  options = delib.singleEnableOption config.myconfig.dux.enable;

  nixos.ifEnabled = {
    services.displayManager.dux-greeter = {
      enable = true;
      compositor.name = "niri";
      configHome = "/home/${homeManagerUser}";
    };
  };
}
