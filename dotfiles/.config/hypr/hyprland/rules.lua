hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0 })

hl.window_rule({
  match = { float = false, workspace = "w[tv1]" },
  border_size = 0,
  rounding = 0,
  no_shadow = true
})

hl.window_rule({
  match = { float = false, workspace = "f[1]" },
  border_size = 0,
  rounding = 0,
  no_shadow = true
})

hl.window_rule({
  match = { class = [[^org\.pulseaudio\.pavucontrol$]] },
  float = true,
  size = { 614, 500 },
  move = { "monitor_w - (window_w + 6)", 36 },
  animation = "slide top",
  pin = true,
  dim_around = true
})

hl.window_rule({
  match = { class = [[^qimgv$]] },
  suppress_event = "maximize"
})

hl.window_rule({
  match = { class = [[^org\.qbittorrent\.qBittorrent$]], title = [[negative:^qBittorrent.*$]] },
  float = true
})

hl.window_rule({
  match = { class = [[^firefox$]], title = [[^Library$]] },
  float = true
})

hl.window_rule({
  match = { title = [[^(File Operation Progress|Rename ".*"|Choose .*|Extract( archive)?|Compress|Save .*|Open .*)$]] },
  float = true
})

hl.layer_rule({
  match = { namespace = [[^rofi$]] },
  order = 1,
  animation = "slide top",
  dim_around = true
})

hl.layer_rule({
  match = { namespace = [[^notifications$]] },
  animation = "slide right",
  above_lock = 1
})

hl.layer_rule({
  match = { namespace = [[^screenshot-dim$]] },
  no_anim = true,
  above_lock = 1
})

clipboardRule = hl.layer_rule({
  match = { namespace = [[^rofi$]] },
  animation = "popin 87%",
  dim_around = false
})

clipboardRule:set_enabled(false)

