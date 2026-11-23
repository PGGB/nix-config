{ delib, host, ... }:
delib.module {
  name = "programs.carapace";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.carapace = {
      enable = true;
    };

    # Let the native completion handle ansible commands instead of carapace's bridge.
    home.sessionVariables.CARAPACE_EXCLUDES = "ansible,ansible-playbook,ansible-vault,ansible-galaxy,ansible-doc,ansible-inventory,ansible-config,ansible-console";
  };
}
