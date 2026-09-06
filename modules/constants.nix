{ delib, ... }:
delib.module {
  name = "constants";

  options.constants = with delib; {
  };

  myconfig.always =
    { cfg, ... }:
    {
      args.shared.constants = cfg;
    };
}
