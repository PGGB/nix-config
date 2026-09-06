{
  delib,
  lib,
  config,
  pkgs,
  inputs,
  homeManagerUser,
  ...
}:
let
  flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
  shared = {
    settings = {
      experimental-features = "nix-command flakes";
      flake-registry = "";
      nix-path = config.nix.nixPath;
      warn-dirty = false;

      trusted-users = [ homeManagerUser ];
    };
    channel.enable = false;
    nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
    package = pkgs.lixPackageSets.stable.lix;
  };

in
delib.module {
  name = "nix";

  nixos.always = {
    nix = {
      registry = lib.mapAttrs (_: flake: { inherit flake; }) flakeInputs;
    }
    // shared;
  };

  darwin.always = {
    nix =
      let
        # nix-darwin pins `nixpkgs` to the nixpkgs-darwin the system is built
        # with; let it own that entry instead of conflicting with ours.
        registryInputs = lib.filterAttrs (n: _: n != "nixpkgs") flakeInputs;
      in
      {
        registry = lib.mapAttrs (_: flake: { inherit flake; }) registryInputs;
      }
      // shared;
  };
}
