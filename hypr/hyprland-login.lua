hl.config({
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        disable_hyprland_guiutils_check = true
    }
})

hl.exec_cmd("hyprlock --immediate --immediate-render & hyprctl dispatch 'hl.dsp.exit()' & ~/.hyprlandrc")
