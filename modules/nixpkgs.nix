{
  delib,
  inputs,
  pkgs,
  ...
}:
delib.module {
  name = "nixpkgs";

  myconfig.always.args.shared.pkgs-unstable =
    inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
}
