{
  delib,
  host,
  moduleSystem,
  ...
}:
delib.module {
  name = "programs.vicinae";

  options = delib.singleEnableOption (host.guiFeatured && moduleSystem == "nixos");

  home.ifEnabled = {
    programs.vicinae = {
      enable = true;
      systemd.enable = true;
      settings = {
        theme.light.name = "catppuccin-latte";
        theme.dark.name = "catppuccin-macchiato";
      };
    };
  };
}
