{
  delib,
  inputs,
  pkgs,
  ...
}:
delib.module {
  name = "nixpkgs";

  myconfig.always.args.shared.pkgs-unstable =
    import inputs.nixpkgs-unstable {
      system = pkgs.stdenv.hostPlatform.system;
      inherit (pkgs) config;
    };
}
