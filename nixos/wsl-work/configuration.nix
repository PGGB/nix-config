{
  inputs,
  pkgs,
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
{
  imports = [
    inputs.nixos-wsl.nixosModules.default
    ../common-configuration.nix
  ];

  wsl.enable = true;
  wsl.wslConf.network.hostname = "nixos-wsl-work"; # Define your hostname.

  networking.proxy = {
    default = "http://localhost:3128";
    noProxy = "127.0.0.1,localhost";
  };

  security.pki.certificateFiles = map toPem workCertDefs;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  # environment.systemPackages = with pkgs; [
  # ];

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
