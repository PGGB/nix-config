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

  # The system is built from `inputs.nixpkgs` (master), but ad-hoc commands
  # like `nix run nixpkgs#...`, `nix-shell -p`, and `comma` resolve `nixpkgs`
  # through NIX_PATH / the flake registry. Point those at the Hydra-cached
  # unstable pin to avoid compiling master revisions for one-off tools.
  adHocNixpkgs = "nixpkgs-unstable";

  nixPath = lib.mapAttrsToList (
    n: _: "${n}=flake:${if n == "nixpkgs" then adHocNixpkgs else n}"
  ) flakeInputs;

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
    # NixOS's flake-built config otherwise pins `nixpkgs=flake:nixpkgs` in
    # NIX_PATH and `/etc/nix/registry.json` to the system's nixpkgs (master).
    # Disable that so our ad-hoc unstable mapping below is the only one.
    nixpkgs.flake = {
      setNixPath = false;
      setFlakeRegistry = false;
    };
    nix = {
      registry = (lib.mapAttrs (_: flake: { inherit flake; }) flakeInputs) // {
        nixpkgs.flake = inputs.${adHocNixpkgs};
      };
    }
    // shared;
  };

  darwin.always = {
    nix =
      let
        # nix-darwin pins `nixpkgs` to the nixpkgs-unstable the system is built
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
