{
  delib,
  host,
  pkgs-unstable,
  ...
}:
delib.module {
  name = "programs.devenv";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    home.packages = [ pkgs-unstable.devenv ];
  };
}
