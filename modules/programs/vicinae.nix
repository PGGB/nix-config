{
  delib,
  host,
  moduleSystem,
  ...
}:
delib.module {
  name = "vicinae";

  options = delib.singleEnableOption (host.guiFeatured && moduleSystem == "nixos");

  home.ifEnabled = {
    programs.vicinae = {
      enable = true;
      systemd.enable = true;
      settings = {
        theme.name = "catppuccin-macchiato";
      };
    };
  };
}
