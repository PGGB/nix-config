{ delib, ... }:
delib.host {
  name = "nixos";

  nixos = {
    # Bootloader
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    boot.initrd.kernelModules = [ "amdgpu" ];

    boot.kernelModules = [ "ntsync" ];
  };
}
