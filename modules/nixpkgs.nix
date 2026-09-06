{
  delib,
  inputs,
  pkgs,
  ...
}:
let
  nixpkgs = {
    overlays = [
      (final: prev: {
        inherit (prev.lixPackageSets.stable)
          nixpkgs-review
          nix-eval-jobs
          nix-fast-build
          colmena
          ;
      })
    ];
    config.allowUnfree = true;
  };
in
delib.module {
  name = "nixpkgs";

  myconfig.always.args.shared.pkgs-unstable = import inputs.nixpkgs-unstable {
    system = pkgs.stdenv.hostPlatform.system;
    inherit (pkgs) config;
  };

  nixos.always = { inherit nixpkgs; };
  darwin.always = { inherit nixpkgs; };
}
