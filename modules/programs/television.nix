{
  delib,
  config,
  pkgs,
  inputs,
  constants,
  moduleSystem,
  host,
  ...
}:
let
  pkgs-unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  inherit (constants) username;
  hm-config = if moduleSystem == "home" then config else config.home-manager.users.${username};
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
      extraConfig = "source ${hm-config.programs.television.package}/share/television/completion.nu";
    };
  };
}
