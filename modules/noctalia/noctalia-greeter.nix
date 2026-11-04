{
  delib,
  config,
  homeManagerUser,
  pkgs,
  ...
}:
delib.module {
  name = "noctalia.greeter";

  options = delib.singleEnableOption config.myconfig.noctalia.enable;

  nixos.ifEnabled = {
    services.displayManager.noctalia-greeter = {
      enable = true;
      passwordlessSyncUsers = [ homeManagerUser ];

      cursorTheme = {
        package = pkgs.rose-pine-cursor;
        name = "BreezeX-RosePine-Linux";
      };
    };
  };
}
