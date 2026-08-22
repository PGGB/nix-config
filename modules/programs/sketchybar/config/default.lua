local colors = require("colors")

sbar.default({
  padding_left = 3,
  padding_right = 3,
  icon = {
    font = {
      family = "SF Symbols",
      style = "Bold",
      size = 17.0,
    },
    padding_left = 3,
    padding_right = 3,
    y_offset = 1,
    background = {
      drawing = "on",
      image = {
        scale = 0.8,
        corner_radius = 16,
      },
    },
    color = colors.text,
  },
  label = {
    color = colors.text,
    font = {
      family = "SF Mono",
      style = "Regular",
      size = 16.0,
    },
    padding_left = 3,
    padding_right = 3,
  },
})
