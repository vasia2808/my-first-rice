hl.config({
  general = {
    gaps_out = 8,
    gaps_in = 4,
    border_size = 2,

    col = {
      active_border = "rgb(8c2d2a)",
      inactive_border = "rgba(191319eb)"
    }
  },

  decoration = {
    rounding = 3,
    dim_special = 0.4,
    dim_around = 0.4,

    shadow = {
      range = 5,
      render_power = 2
    },

    blur = {
      enabled = false
    }
  },

  dwindle = {
    preserve_split = true
  },

  input = {
    float_switch_override_focus = 0,

    kb_layout = "us,ru,ua",
    kb_options = "grp:shifts_toggle",

    touchpad = {
      natural_scroll = true
    }
  },

  misc = {
    initial_workspace_tracking = 0
  },

  cursor = {
    hotspot_padding = 0
  },

  ecosystem = {
    no_update_news = true,
    no_donation_nag = true
  }
})

