{
  delib,
  homeconfig,
  ...
}:
delib.module {
  name = "programs.television";

  options = delib.singleEnableOption false;

  home.ifEnabled = {
    programs.television = {
      enable = true;
    };

    programs.nushell = {
      extraConfig = "source ${homeconfig.programs.television.package}/share/television/completion.nu";
    };
  };
}
