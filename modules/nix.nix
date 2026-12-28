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

  nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;

  settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    flake-registry = "";
    nix-path = config.nix.nixPath;
    warn-dirty = false;
    extra-substituters = [
      "https://pggb-nix-config.cachix.org?priority=30"
    ];
    extra-trusted-public-keys = [
      "pggb-nix-config.cachix.org-1:47++4npKawkI3Cjci3VnEHvqkxwBQ5Lk12O6380EzRg="
    ];
  };

  shared = {
    settings = settings // {
      trusted-users = [ homeManagerUser ];
    };
    channel.enable = false;
    inherit nixPath;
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

  home.always = {
    nix = {
      inherit settings nixPath;
      package = lib.mkDefault shared.package;
    };
  };
}
