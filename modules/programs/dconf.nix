{
  delib,
  host,
  constants,
  ...
}:
delib.module {
  name = "programs.dconf";

  options = delib.singleEnableOption host.guiFeatured;

  nixos.ifEnabled = {
    programs.dconf.profiles.user.databases = [
      {
        settings = {
          "org/gnome/desktop/interface" = {
            gtk-enable-primary-paste = true;
          };
        };
      }
    ];
  };
}
