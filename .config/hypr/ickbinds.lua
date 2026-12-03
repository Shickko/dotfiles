local src = require("ickconf")
local rs = {}

local function kbind(ctl, key)
  return (ctl .. " + " .. key)
end
local function tui_open(tar)
  if (tar == nil) then 
  return (src.dfexec.terminal) end
  return (src.dfexec.terminal .. " -e " .. tar)
end

rs.utils_prtscrn = {
  kbind('', 'Print'),
  hl.dsp.exec_cmd("grim -o " .. src.monitors.mPrimary.output .. " ~/Downloads/prtsc.png")
}
rs.utils_prtscrn_ext = {
  kbind(src.ctlmain, 'Print'),
  hl.dsp.exec_cmd("grim -o " .. src.monitors.mExtension.output .. " ~/Downloads/prtsc.png")
}
rs.utils_barToggle = {
  kbind(src.ctlmain, 'TAB'),
  hl.dsp.exec_cmd("bash " .. src.locdir.bashctl .. "/icko_utils.sh --topbar-toggle")
}
rs.utils_nightmodeON = {
  kbind(src.ctlmain, 'N'),
  hl.dsp.exec_cmd("bash " .. src.locdir.bashctl .. "/icko_utils.sh --nighttime 1")
}
rs.utils_nightmodeOFF = {
  kbind(src.ctlsub, 'N'),
  hl.dsp.exec_cmd("bash " .. src.locdir.bashctl .. "/icko_utils.sh --nighttime 0")
}
rs.utils_focusmode = {
  kbind(src.ctlmain, 'F'),
  function()
    hl.config({
      decoration = {
        active_opacity    = 1.00,
        inactive_opacity  = 1.00,
      }
    })
  end
}
rs.utils_focuskitty = {
  kbind(src.ctlmain, 'F'),
  hl.dsp.exec_cmd("cp ~/.config/kitty/kitty_focus.conf " ..
  "~/.config/kitty/kitty.conf")
}
rs.utils_nofocusmode = {
  kbind(src.ctlsub, 'F'),
  function()
    hl.config({
      decoration = {
        active_opacity    = 0.98,
        inactive_opacity  = 0.92,
      }
    })
  end
}
rs.utils_nofocuskitty = {
  kbind(src.ctlsub, 'F'),
  hl.dsp.exec_cmd("cp ~/.config/kitty/kitty_main.conf " ..
  "~/.config/kitty/kitty.conf")
}
rs.utils_uvol = {
  "XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ " .. 
  src.utils.stageVol .."%+")
}
rs.utils_lvol = {
  "XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ " ..
  src.utils.stageVol .. "%-")
}
rs.utils_mvol = {
  "XF86AudioMute",
  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
}
rs.utils_ubns = {
  "XF86MonBrightnessUp",
  hl.dsp.exec_cmd("brightnessctl s " ..
  src.utils.stageBns .. "%+")
}
rs.utils_dbns = {
  "XF86MonBrightnessDown",
  hl.dsp.exec_cmd("brightnessctl s " ..
  src.utils.stageBns .. "%-")
}
rs.terminal     = { kbind(src.ctlmain, 'Q'), hl.dsp.exec_cmd(tui_open()) }
rs.filemanager  = { kbind(src.ctlmain, 'E'), hl.dsp.exec_cmd(tui_open(src.dfexec.fileManager)) }
rs.texteditor   = { kbind(src.ctlmain, 'T'), hl.dsp.exec_cmd(tui_open(src.dfexec.textEditor)) }
rs.switcher     = { kbind(src.ctlmain, 'R'), hl.dsp.exec_cmd(src.dfexec.switcher) } 
rs.screenlock   = { kbind(src.ctlmain, 'L'), hl.dsp.exec_cmd(src.dfexec.locker) }

rs.hypr_exit        = { kbind(src.ctlmain, 'M'), hl.dsp.exit() }
rs.hypr_pseudo      = { kbind(src.ctlmain, 'P'), hl.dsp.window.pseudo() }
rs.hypr_closeactive = { kbind(src.ctlmain, 'C'), hl.dsp.window.close("activewindow") }
rs.hypr_killactive  = { kbind(src.ctlsub,  'C'), hl.dsp.window.kill("activewindow") }
rs.hypr_togglefloat = { kbind(src.ctlmain, 'V'), hl.dsp.window.float() } 
rs.hypr_togglesplit = { kbind(src.ctlmain, 'J'), hl.dsp.layout("togglesplit") }
rs.openspace_extra = { kbind(src.ctlmain, 'S'),  hl.dsp.workspace.toggle_special("extra") }
rs.mvtospace_extra = { kbind(src.ctlsub,  'S'),  hl.dsp.window.move({ workspace = "special:extra" }) }
rs.resizeR  = { kbind(src.ctlmain, "mouse:273"), hl.dsp.window.resize() }
rs.resizeL  = { kbind(src.ctlsub,  "mouse:272"), hl.dsp.window.resize() }
rs.free_mv  = { kbind(src.ctlmain, "mouse:272"), hl.dsp.window.drag() }
rs.mvi_u = { kbind(src.ctlsub, "K"),     hl.dsp.focus({ direction = 'u' }) }
rs.mvi_d = { kbind(src.ctlsub, "J"),   hl.dsp.focus({ direction = 'd' }) }
rs.mvi_l = { kbind(src.ctlsub, "L"),   hl.dsp.focus({ direction = 'l' }) }
rs.mvi_r = { kbind(src.ctlsub, "H"),  hl.dsp.focus({ direction = 'r' }) }
rs.mv_u = { kbind(src.ctlmain, "up"),     hl.dsp.focus({ direction = 'u' }) }
rs.mv_d = { kbind(src.ctlmain, "down"),   hl.dsp.focus({ direction = 'd' }) }
rs.mv_l = { kbind(src.ctlmain, "left"),   hl.dsp.focus({ direction = 'l' }) }
rs.mv_r = { kbind(src.ctlmain, "right"),  hl.dsp.focus({ direction = 'r' }) }

for _, var in pairs(rs) do
  hl.bind(var[1], var[2])
end

for i = 1, 9 do
  hl.bind(kbind(src.ctlmain, tostring(i)), hl.dsp.focus({ workspace = i }))
  hl.bind(kbind(src.ctlsub,  tostring(i)), hl.dsp.window.move({ workspace = i })) --, true, "activewindow"))
end

return rs
