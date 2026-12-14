local mainMod = "SUPER"
local secondMod = "SHIFT"
local runapp = "runapp -e __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/50_mesa.json -e VK_DRIVER_FILES=/usr/share/vulkan/icd.d/intel_icd.json -e __GLX_VENDOR_LIBRARY_NAME=mesa "
local runappNv  = "runapp -e __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/10_nvidia.json -e VK_DRIVER_FILES=/usr/share/vulkan/icd.d/nvidia_icd.json -e LIBVA_DRIVER_NAME=nvidia -e __NV_PRIME_RENDER_OFFLOAD=1 -e __VK_LAYER_NV_optimus=NVIDIA_only -e __GLX_VENDOR_LIBRARY_NAME=nvidia "

local function keys(...)
    return table.concat({ ... }, " + ")
end


hl.bind(keys(mainMod, "Return"), hl.dsp.exec_cmd(runapp .. "kitty --single-instance"))
hl.bind(keys(mainMod, "Space"), hl.dsp.exec_cmd(runapp .. "--slice background-graphical.slice -- fuzzel --override=main.launch-prefix='" .. runapp .. "' --override=main.message='run on Intel iGPU'"))
hl.bind(keys(mainMod, "N"), hl.dsp.exec_cmd(runapp .. "--slice background-graphical.slice -- fuzzel --override=main.launch-prefix='" .. runappNv .. "' --override=main.message='run on NVIDIA GPU'"))
hl.bind(keys(mainMod, secondMod, "Q"), hl.dsp.window.close())
hl.bind(keys(mainMod, secondMod, "E"), hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind(keys(mainMod, secondMod, "Space"), hl.dsp.exec_cmd(runapp .. "uuctl"))

hl.bind(keys(mainMod, "V"), hl.dsp.window.float({ action = "toggle" }))
hl.bind(keys(mainMod, "F"), hl.dsp.window.fullscreen_state({ internal = 2, client = 0, action = "toggle" }))
hl.bind(keys(mainMod, "P"), hl.dsp.window.pseudo({ action = "toggle" }))

-- switch workspaces
for i = 1,9,1
do
    hl.bind(keys(mainMod, i), hl.dsp.focus({ workspace = i }))
end

-- move windows across workspaces
for i = 1,9,1
do
    hl.bind(keys(mainMod, secondMod, i), hl.dsp.window.move({ workspace = i }))
end

-- scroll through workspaces
hl.bind(keys(mainMod, "mouse_down"), hl.dsp.focus({workspace = "e+1"}), { mouse = true })
hl.bind(keys(mainMod, "mouse_up"), hl.dsp.focus({workspace = "e-1"}), { mouse = true })
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })

hl.bind(keys(mainMod, "mouse:272"), hl.dsp.window.drag(), { mouse = true })    -- ALT + LMB: Move a window
hl.bind(keys(mainMod, "mouse:273"), hl.dsp.window.resize(), { mouse = true })  -- ALT + RMB: Resize a window

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl pause"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(runapp .. "brightnessctl --device=intel_backlight set 5%-"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(runapp .. "brightnessctl --device=intel_backlight set +5%"))

hl.bind("Print", hl.dsp.exec_cmd("runapp hyprshot -m window --clipboard-only"))
hl.bind("SUPER + ALT + D", hl.dsp.exec_cmd("runapp /usr/lib/hyprwhspr/config/hyprland/hyprwhspr-tray.sh record"), { description = "Speech-to-text" })
hl.bind("XF86Eject", hl.dsp.exec_cmd("runapp /usr/lib/hyprwhspr/config/hyprland/hyprwhspr-tray.sh record"), { description = "Speech-to-text" })
