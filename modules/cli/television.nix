{
  config,
  pkgs-unstable,
  ...
}:
{
  programs.television = {
    enable = true;

    package = pkgs-unstable.television;
  };

  programs.nushell = {
    extraConfig = "source ${config.programs.television.package}/share/television/completion.nu";
  };
}
