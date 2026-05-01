{
  delib,
  host,
  inputs,
  ...
}:
delib.module {
  name = "nix-index-database";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    imports = [ inputs.nix-index-database.homeModules.nix-index ];

    programs.nix-index-database.comma.enable = true;
  };
}
