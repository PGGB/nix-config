{
  delib,
  inputs,
  host,
  lib,
  ...
}:
delib.module {
  name = "services.littlesnitch";

  options = delib.singleEnableOption host.guiFeatured;

  nixos.always = {
    imports = [ (inputs.littlesnitch + "/modules/littlesnitch.nix") ];
    nixpkgs.overlays = [ inputs.littlesnitch.overlays.default ];
  };

  nixos.ifEnabled = {
    services.littlesnitch.enable = true;
    systemd.services.littlesnitch.serviceConfig = {
      CapabilityBoundingSet = lib.mkForce [
        "CAP_BPF"
        "CAP_DAC_READ_SEARCH"
        "CAP_NET_BIND_SERVICE"
        "CAP_PERFMON"
        "CAP_SETPCAP"
        "CAP_SYS_ADMIN"
        "CAP_SYS_RESOURCE"
        "CAP_SETUID"
        "CAP_SETGID"
      ];
    };
  };
}
