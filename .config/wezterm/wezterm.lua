local wezterm = require 'wezterm'

local config = wezterm.config_builder()

config.automatically_reload_config = true
config.color_scheme = "OneHalfLight"
local palette = {
  "#383a42", "#e45649", "#50a14f", "#c18401",
  "#0184bc", "#a626a4", "#0997b3", "#fafafa",
}
config.colors = {
  foreground = "#383a42",
  background = "#fafafa",
  ansi = palette,
  brights = palette,
  cursor_bg = "#383a42",
  cursor_fg = "#fafafa",
  cursor_border = "#383a42",
  selection_fg = "#383a42",
  selection_bg = "#bfceff",
}
config.font = wezterm.font("UDEV Gothic NF")
config.font_size = 14.0
config.enable_tab_bar = false
config.window_padding = {
  left = 0,
  right = 0,
  top = 0,
  bottom = 0,
}

return config
