hl.on("hyprland.start", function() 
  hl.exec_cmd("dbus-update-activation-environment --systemd XDG_SESSION_TYPE XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("waybar")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
  hl.exec_cmd("wl-clip-persist --clipboard regular")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  hl.exec_cmd("playerctld daemon")

  hl.exec_cmd("qbittorrent")
  hl.exec_cmd("Telegram -startintray")
  hl.exec_cmd("firefox")

  hl.exec_cmd("hyprlock")
end)

local qbittorrent_handler

qbittorrent_handler = hl.on("window.open", function(window)
  if window.class == "org.qbittorrent.qBittorrent" then
    hl.timer(function()
      hl.dispatch(hl.dsp.window.close({ window = window }))
    end, { timeout = 1000, type = "oneshot" })
    qbittorrent_handler:remove()
  end
end)

