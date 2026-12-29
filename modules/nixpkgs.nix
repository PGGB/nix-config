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
      (final: prev:
        {
          inherit (prev.lixPackageSets.stable)
            nixpkgs-review
            nix-eval-jobs
            nix-fast-build
            colmena
            ;
        }
        // lib.optionalAttrs prev.stdenv.hostPlatform.isDarwin {
          # crosvm's MacNative.m passes IOSurfaceRef* where IOSurfaceRef is
          # expected; newer Clang treats -Wincompatible-pointer-types as fatal.
          # TODO: remove once nixpkgs master fixes rutabaga_gfx on darwin.
          rutabaga_gfx = prev.rutabaga_gfx.overrideAttrs (old: {
            env = (old.env or { }) // {
              NIX_CFLAGS_COMPILE =
                ((old.env.NIX_CFLAGS_COMPILE or "") + " -Wno-error=incompatible-pointer-types");
            };
          });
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
