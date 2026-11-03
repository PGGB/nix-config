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

  nixos.always = { inherit nixpkgs; };
  darwin.always = { inherit nixpkgs; };
}
