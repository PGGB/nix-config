{
  delib,
  pkgs,
  host,
  ...
}:
delib.module {
  name = "programs.helix";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    home.sessionVariables = {
      EDITOR = "hx";
      VISUAL = "hx";
    };

    programs.helix = {
      enable = true;
      settings = {
        keys.insert = {
          "C-[" = "normal_mode";
        };
        editor = {
          line-number = "relative";
          true-color = true;
        };
      };
      extraPackages = with pkgs; [
        nil
        nixfmt
      ];
      languages = {
        language = [
          {
            name = "nix";
            auto-format = true;
          }
        ];
      };
    };
  };
}
