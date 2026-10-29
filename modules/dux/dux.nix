{
  delib,
  inputs,
  pkgs-unstable,
  ...
}:
delib.module {
  name = "dux";

  options = delib.singleEnableOption false;

  nixos.always = {
    disabledModules = [ "programs/wayland/dms-shell.nix" ];
    imports = [
      (inputs.nixpkgs-unstable + "/nixos/modules/programs/wayland/dux-shell.nix")
    ];
  };

  nixos.ifEnabled = {
    programs.dux-shell = {
      enable = true;
      package = pkgs-unstable.dux-shell;
      quickshell.package = pkgs-unstable.quickshell;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
    };
  };
}
