-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
  general = {
    gaps_in          = 5,
    gaps_out         = 15,

    border_size      = 0,

    col              = {
      active_border   = { colors = { "rgb(89b4fa)" }},
      inactive_border = { colors = { "rgba(89b4fa77)" }},
    },

    -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
    resize_on_border = false,

    -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
    allow_tearing    = false,

    layout           = "dwindle",
  },

  decoration = {
    rounding         = 12,
    rounding_power   = 3,

    -- Change transparency of focused and unfocused windows
    active_opacity   = 1.0,
    inactive_opacity = 1.0,

    shadow           = {
      enabled      = true,
      range        = 50,
      render_power = 10,
      color        = 0xee1a1a1a,
    },

    blur             = {
      enabled  = true,
      size     = 5,
      passes   = 1,
      vibrancy = 0.1696,
    },
  },

  animations = {
    enabled = true,
  },
})

hl.config({
  xwayland = {
    force_zero_scaling = true
  }
})
