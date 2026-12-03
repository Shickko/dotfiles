local dir_index = "~/.config/hypr"
local rs = {}
rs.do_bgAnimated  = false
rs.vi_insertmode  = false
rs.ctlmain = "SUPER"
rs.ctlsub  = "SUPER + CTRL"
rs.monitors = {
  mPrimary = {
    output = "eDP-1",
    position = "0x0",
    mode = "2560x1600@165",
    scale = 1,
  },
  mExtension = {
    output = "HDMI-A-1",
    position = "2560x0",
    mode = "2560x1440@144",
    scale = 1,
  }, 
--[[  mExtension = {
    output = "HDMI-A-1",
    position = "2560x400",
    mode = "1024x600@60",
    scale = 1,
  },
  ]]--
}
rs.dfexec = {
  terminal    = "kitty",
  textEditor  = "nvim",
  fileManager = "yazi",
  switcher    = "rofi -show drun",
  locker      = "hyprlock",
}
rs.utils = {
  stageVol    = 2,
  stageBns    = 5,
  bgAnimated  = 3295175004,
}
rs.locdir = {
  bashctl   = dir_index .. "/bashctl",
  resources = dir_index .. "/resources",
}
return rs;
