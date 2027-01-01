-- Ref https://wiki.hypr.land/configuring/core/rules/workspace-rules/
hl.window_rule({
  name = "discord-wider-column",
  match = { class = "^(discord|vesktop|WebCord)$" },
  scrolling_width = 0.75,
  workspace = "2 silent",
})

hl.window_rule({
  name = "spotify-wider-column",
  match = { class = "^(spotify)$" },
  scrolling_width = 0.75,
  workspace = "3 silent",
})

hl.window_rule({
  -- Ignore maximize requests from all apps.
  name = "suppress-maximize-events",
  match = { class = ".*" },

  suppress_event = "maximize",
})

hl.window_rule({
  -- Fix some dragging issues with XWayland
  name = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },

  no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
  name = "move-hyprland-run",
  match = { class = "hyprland-run" },

  move = "20 monitor_h-120",
  float = true,
})
