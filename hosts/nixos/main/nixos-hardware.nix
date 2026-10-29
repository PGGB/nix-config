{
  delib,
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:
delib.host {
  name = "nixos";

  nixos = {
    imports = [
      (modulesPath + "/installer/scan/not-detected.nix")
    ];

    boot.initrd.availableKernelModules = [
      "nvme"
      "ahci"
      "xhci_pci"
      "usbhid"
      "usb_storage"
      "sd_mod"
      "sr_mod"
    ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];
    # tiny_power_button grabs the ACPI power button and sends SIGRTMIN+4 to
    # PID 1 directly, bypassing logind, inhibitors and the desktop entirely.
    # Blacklisting it lets the regular `button` driver handle the key.
    boot.blacklistedKernelModules = [ "tiny_power_button" ];

    fileSystems."/" = {
      device = "/dev/disk/by-uuid/543e3a07-e1dd-49b7-99d0-13aa767592a1";
      fsType = "ext4";
    };

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/C9D6-DDBF";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };

    fileSystems."/mnt/extra" = {
      device = "/dev/disk/by-uuid/f112812a-3ca1-4c5f-8643-5b18d88df15e";
      fsType = "ext4";
    };

    fileSystems."/mnt/sandisk" = {
      device = "/dev/disk/by-uuid/54461a2e-4143-4349-a612-0f325c901aa1";
      fsType = "btrfs";
    };

    fileSystems."/mnt/crucial" = {
      device = "/dev/disk/by-uuid/ef9a9e9d-b28c-4199-9998-d4d7b6759419";
      fsType = "btrfs";
    };

    swapDevices = [
      {
        device = "/var/lib/swapfile";
        size = 16 * 1024;
      }
    ];

    boot.kernelParams = [
      "zswap.enabled=1" # enables zswap
      "zswap.compressor=lz4" # compression algorithm
      "zswap.max_pool_percent=20" # maximum percentage of RAM that zswap is allowed to use
      "zswap.shrinker_enabled=1" # whether to shrink the pool proactively on high memory pressure
    ];
    boot.initrd.kernelModules = [ "lz4" ];
    boot.initrd.systemd.enable = true;

    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}
