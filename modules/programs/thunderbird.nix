{
  delib,
  lib,
  moduleSystem,
  host,
  ...
}:
let
  # mail-secrets.json is encrypted with git-crypt. When the repo is unlocked it
  # evaluates to an attrset of account definitions; when locked (or absent) the
  # import fails and we gracefully fall back to no accounts.
  mailSecretsPath = ../../secrets/mail-secrets.json;
  mailSecrets =
    if builtins.pathExists mailSecretsPath then
      let
        content = builtins.readFile mailSecretsPath;
      in
      if builtins.substring 0 1 content == "{" then builtins.fromJSON content else { }
    else
      { };
  hasMailSecrets = mailSecrets != { };
in
delib.module {
  name = "programs.thunderbird";

  options = delib.singleEnableOption (moduleSystem == "nixosConfiguration" && !host.workFeatured);

  home.ifEnabled = {
    programs.thunderbird = {
      enable = true;
      profiles.default = {
        isDefault = true;
      };
    };

    accounts.email.accounts = lib.mkIf hasMailSecrets (
      lib.mapAttrs (_name: secret: {
        address = secret.address;
        realName = secret.realName;
        userName = secret.address;
        primary = _name == "default";
        flavor = secret.flavor;
        thunderbird.enable = true;
      }) mailSecrets
    );
  };
}
