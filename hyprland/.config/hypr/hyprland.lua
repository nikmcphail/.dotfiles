-- https://wiki.hypr.land/configuring/

require("keybinds")
require("environment")
require("animations")
require("window-rules")
require("input")

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
  output = "eDP-1",
  mode = "3840x2400@60",
  position = "auto",
  scale = "2.5",
})

-- See https://wiki.hypr.land/configuring/core/autostart/
hl.on("hyprland.start", function()
  hl.exec_cmd("noctalia")
  hl.exec_cmd("kitty", { workspace = "special:scratchpad silent" })
  hl.exec_cmd("discord")
  hl.exec_cmd("spotify-launcher")
  hl.exec_cmd(
    "sh -c 'until noctalia msg notification-dnd-status >/dev/null 2>&1; do sleep 0.5; done; noctalia msg notification-dnd-set on'"
  )
  hl.exec_cmd("hyprpm reload")
end)

-- See https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
  general = {
    gaps_in = 2,
    gaps_out = 2,
    border_size = 2,
    resize_on_border = false,
    allow_tearing = false,
    layout = "scrolling",
  },

  scrolling = {
    fullscreen_on_one_column = false,
    column_width = 0.5,
    focus_fit_method = 1,
    follow_focus = 1,
    follow_min_visible = 0.4,
    explicit_column_widths = "0.5, 0.75, 1.0",
    wrap_focus = false,
    wrap_swapcol = false,
    direction = "right",
  },

  render = {
    cm_auto_hdr = 0,
  },

  decoration = {
    rounding = 0,
    rounding_power = 1,

    shadow = {
      enabled = true,
      range = 12,
      render_power = 3,
    },

    blur = {
      enabled = true,
      size = 4,
      passes = 2,
      vibrancy = 0.1696,
    },

    dim_special = 0.8,
  },

  animations = {
    enabled = true,
  },
})

hl.config({
  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
  },
})

hl.config({
  layers = {
    allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
  },
})

-- For Noctalia Color templates
require("noctalia").apply_theme()
