{ delib, ... }:
delib.module {
  name = "services.syncthing";

  options.services.syncthing = with delib; {
    enable = boolOption false;
    folders = attrsOption null;
  };

  home.ifEnabled =
    { cfg, ... }:
    {
      services.syncthing = {
        enable = true;

        settings.devices.tower.id = "23FPSXZ-H5FCZQY-PIGX6AG-7S6CIVT-IVHFSIQ-M7KZNP5-ONJWC7O-HKMEVAU";
        settings.folders = cfg.folders;
      };
    };

}
