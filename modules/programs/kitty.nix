{
  delib,
  host,
  ...
}:
delib.module {
  name = "programs.kitty";

  options = delib.singleEnableOption host.guiFeatured;

  home.ifEnabled = {
    programs.kitty = {
      enable = true;

      settings = {
        font_family = "Uiua386";
        font_size = 18;
        background_opacity = 0.9;
        background_blur = 8;
        # hide_window_decorations = "titlebar-only";
        window_padding_width = 2;
        pixel_scroll = "no";
      };

      extraConfig = ''
        modify_font cell_height -20px
        modify_font baseline 6
      '';
    };
  };
}
