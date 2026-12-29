{
  delib,
  lib,
  moduleSystem,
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
  # Standalone Home Manager configs need `allowUnfree` too, but NixOS/darwin
  # integrate Home Manager with `useGlobalPkgs = true`, which forbids setting
  # `nixpkgs` options in the user profile.
  home.always = lib.mkIf (moduleSystem == "home") { inherit nixpkgs; };
}
