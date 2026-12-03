local ickconf  = require("ickconf")
local ickbinds = require("ickbinds")
hl.on("hyprland.start", function()
--[[ 
     Graphical-Session.target Bindings (https://wiki.hypr.land)
     I'm implementing this work-around for xdg-desktop-portal's 
     dependencies issue at
        hyprland-session & xdg-desktop-portal
          -> xdg-desktop-portal fails to autostart
              (manual exec required)
]]--
  hl.exec_cmd("systemctl --user start hyprland-session.target")
  hl.exec_cmd("systemctl --user start xdg-desktop-portal-hyprland")
  hl.exec_cmd("hyprlock")
--locals
  hl.exec_cmd("fcitx5")
  hl.exec_cmd("eww open stack_main")
  if (ickconf.do_bgAnimated) then 
        hl.exec_cmd("linux-wallpaperengine --scaling stretch --screen-root " ..
          ickconf.monitors.mPrimary.output .. " --bg " ..
          ickconf.utils.bgAnimated  .. " --fps 60")
  else  hl.exec_cmd("hyprpaper") end

end)
hl.on("hyprland.shutdown", function()
  hl.execute("systemctl --user stop hyprland-session.target && sleep 0.1")
end)
hl.monitor(ickconf.monitors.mPrimary)
hl.monitor(ickconf.monitors.mExtension)
hl.config({
  general = {
    layout = "dwindle",
    gaps_in = 0,
    gaps_out = 0,
    border_size = 1,
    resize_on_border = false,
    allow_tearing = true,
    col = {
      active_border = {
        colors = { "rgba(FFFFFFFF)" }, -- {"rgba(400022FF)", "rgba(000000FF)"}, 
        angle = 0,
      },
      inactive_border = { colors = {"rgba(000000FF)"} }
    },
    snap = {
      enabled = true,
      respect_gaps = true,
      window_gap = 5,
      monitor_gap = 5,
    },
  },
  decoration = {
    rounding = 0,
    rounding_power = 1.00,
    active_opacity = 0.98,
    inactive_opacity = 0.92,
    fullscreen_opacity = 1.00,
    border_part_of_window = true,
    blur = {
      enabled = true,
      xray = false,
      size = 2,
      passes = 4,
      vibrancy = 0.125,
    },
    shadow = {
      enabled = false,
      range = 2,
      scale = 1.25,
      offset = {1, 2},
      render_power = 3,
    },
  },
  animations = {
    enabled = false,
  },
  dwindle = {
    preserve_split = true,
  },
  xwayland = {
    force_zero_scaling = true,
  },
  input = {
    kb_layout = "us",
    follow_mouse = 1,
    sensitivity = 0,
    repeat_rate = 30,
    repeat_delay = 600,
    touchpad = {
      natural_scroll = false,
      tap_to_click = true,
      disable_while_typing = true,
      clickfinger_behavior = true,
    },
  },
  cursor = {
    no_hardware_cursors = true,
  },
  misc = {
    --disable_hyprland_cursors = true,
    force_default_wallpaper = -1,
  },
  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
  },
  render = {
    cm_auto_hdr = 0,
  },
})
