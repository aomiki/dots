require("hyprland/startup")
require("hyprland/monitors")
require("hyprland/binds")
require("hyprland/layers")
require("hyprland/apps")
require("hyprland/anims")

hl.config({
   general = {
       gaps_in = 5,
       gaps_out = 5,
       border_size = 2,
       allow_tearing = true,
       col = {
        active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
        inactive_border = "rgba(595959aa)"
       },
       layout = "dwindle"
   },
   decoration = {
    rounding = 10,
    blur = {
        enabled = true,
        size = 2,
        passes = 4,
        input_methods = true,
        popups = true,
        xray = true,
        vibrancy = 0.45,
        vibrancy_darkness = 0.5,
        noise = 0.015
    }
   },
   input = {
    -- ime handles most of it
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
        natural_scroll = false
    }
   },
   debug = {
    -- for gamescope (see https://github.com/ValveSoftware/gamescope/issues/1825)
    full_cm_proto = true
    -- disable_logs = false
   },
   dwindle = {
    -- See https://wiki.hyprland.org/Configuring/Dwindle-Layout/ for more
    preserve_split = true
   },
   xwayland = {
    force_zero_scaling = true
   },
   cursor = {
    no_hardware_cursors = true
   }
})
