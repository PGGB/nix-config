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

      settings = {
        appearance.hide_logo = true;
        cursor.size = 48;
      };

      cursorTheme = {
        package = pkgs.rose-pine-cursor;
        name = "BreezeX-RosePine-Linux";
      };
    };
  };
}
