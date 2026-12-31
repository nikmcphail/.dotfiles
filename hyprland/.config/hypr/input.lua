hl.config({
  input = {
    kb_layout = "us",
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
      natural_scroll = true,
    },
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "scroll_move",
})

hl.gesture({
  fingers = 3,
  direction = "vertical",
  action = "workspace",
})
