{
  delib,
  pkgs,
  inputs,
  ...
}:
let
  workCertDefs = builtins.fromJSON (builtins.readFile ./work-certs.json);
  toPem =
    {
      name,
      url,
      hash,
    }:
    pkgs.runCommand "${name}.pem"
      {
        src = pkgs.fetchurl { inherit url hash; };
        nativeBuildInputs = [ pkgs.openssl ];
      }
      ''
        openssl x509 -inform DER -in "$src" -out "$out"
      '';
in
delib.host {
  name = "nixos-wsl-work";
  system = "x86_64-linux";
  type = "server";

  nixos = {
    imports = [
      inputs.nixos-wsl.nixosModules.default
    ];

    wsl.enable = true;
    wsl.wslConf.network.hostname = "nixos-wsl-work";

    networking.proxy = {
      default = "http://localhost:3128";
      noProxy = "127.0.0.1,localhost";
    };

    security.pki.certificateFiles = map toPem workCertDefs;

    users.users.danieln = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
    };

    system.stateVersion = "25.11";
  };

  home = {
    home.packages = with pkgs; [
      zellij
      wsl-open
    ];
    programs.home-manager.enable = true;
  };
}
