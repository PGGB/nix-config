{
  delib,
  homeconfig,
  pkgs,
  inputs,
  host,
  ...
}:
let
  pkgs-unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
delib.module {
  name = "programs.television";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.television = {
      enable = true;
      package = pkgs-unstable.television;
    };

    programs.nushell = {
      extraConfig = "source ${homeconfig.programs.television.package}/share/television/completion.nu";
    };
  };
}
