{
  delib,
  lib,
  config,
  pkgs,
  inputs,
  constants,
  ...
}:
let
  inherit (constants) username;
in
delib.module {
  name = "nix";

  nixos.always = {
    nix =
      let
        flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
      in
      {
        settings = {
          experimental-features = "nix-command flakes";
          flake-registry = "";
          nix-path = config.nix.nixPath;
          warn-dirty = false;

          trusted-users = [ username ];
        };
        channel.enable = false;
        registry = lib.mapAttrs (_: flake: { inherit flake; }) flakeInputs;
        nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
        package = pkgs.lixPackageSets.stable.lix;
      };

  };
}
