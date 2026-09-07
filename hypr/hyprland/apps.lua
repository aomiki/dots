hl.window_rule({
    name = 'UE',
    match = { class = "UnrealEditor", title = [[\w*]] },
    suppress_event = "active",
    no_max_size = true,
    min_size = { 450, 130 },
    no_initial_focus = true,
    render_unfocused = true
})


local tag_sys_settings = "system-settings"
hl.window_rule({
    match = { class = [[^(org.pulseaudio.pavucontrol|com.saivert.pwvucontrol|cpupower-gui|blueman-manager|hyprsysteminfo|hyprpolkitagent)$]] },
    tag = "+" .. tag_sys_settings
})

hl.window_rule({
    match = { class = [[^(me.kavishdevar.librepods)$]] },
    tag = "+" .. tag_sys_settings
})


local tag_sys_app = "system-app"
hl.window_rule({
    match = { tag = tag_sys_settings },
    tag = "+" .. tag_sys_app,
    float = true,
    pin = true,
    border_size = 0,
    animation = "slide",
    size = {"(monitor_w*0.5)", "(monitor_h*0.7)"}
})

hl.window_rule({
    match = { class = [[^(org.gnome.Nautilus)$]] },
    tag = "+" .. tag_sys_app
})

local tag_user_app = "user-app"
hl.window_rule({
    match = { class = [[^(org.kde.dolphin|org.kde.okular|org.telegram.desktop|obsidian)$]] },
    tag = "+" .. tag_user_app
})

local tag_browser = "browser"
hl.window_rule({
    match = { class = [[^(firefox-developer-edition|zen|chromium)$]] },
    tag = "+" .. tag_browser
})

local tag_pip = "PIP"
hl.window_rule({
    match = { title = [[^(Picture-in-Picture|Picture in picture|画中画)$]] },
    tag = "+" .. tag_pip
})

hl.window_rule({
    match = { class = [[^(org.telegram.desktop)$]], title = [[^(TelegramDesktop)$]] },
    tag = "+" .. tag_pip
})

hl.window_rule({
    match = { class = [[^(spotify)$]] },
    opacity = "1 override 0.85 override 1.0 override",
    render_unfocused = true
})

hl.window_rule({
    match = { class = [[^(chromium-browser)$]] },
    tag = "+" .. tag_pip,
    border_size = 0,
    no_shadow = true,
    no_dim = true,
    decorate = false,
    no_blur = true,
    move = { "80%", "0%" }
})

local tag_popup = "popup"
hl.window_rule({
    match = { class = [[^(code)$]], title = [[^(Visual Studio Code)$]], float = true },
    tag = "+" .. tag_popup
})

local tag_file_chooser = "file-chooser"
hl.window_rule({
    match = { class = [[^(xdg-desktop-portal-gtk)$]], title = [[^(Open File|Open Folder|Choose Files)$]] },
    tag = "+" .. tag_file_chooser
})

hl.window_rule({
    match = { class = [[^(org.telegram.desktop)$]], title = [[^(Choose Files)$]] },
    tag = "+" .. tag_file_chooser
})

hl.window_rule({
    match = { class = [[^(org.kde.dolphin)$]], title = [[^(Choose Application — Dolphin)$]] },
    tag = "+" .. tag_file_chooser
})

hl.window_rule({
    match = { tag = tag_file_chooser },
    tag = "+" .. tag_sys_app
})

local tag_tg_mediaviewer = "tg_mediaviewer"
hl.window_rule({
    match = { class = [[^(org.telegram.desktop)$]], title = [[^(Media viewer)$]] },
    tag = "+" .. tag_tg_mediaviewer
})

hl.window_rule({
    match = { tag = tag_pip },
    float = true,
    pin = true,
    border_size = 0,
    animation = "slide",
    move = { "34%",  "70%" }
})

hl.window_rule({
    match = { tag = tag_tg_mediaviewer },
    maximize = true
})

hl.window_rule({
    match = { tag = tag_sys_settings, float = true, pin = true },
    dim_around = true
})

hl.window_rule({
    match = { tag = tag_sys_settings },
    move = { "(monitor_w*0.26)", "(monitor_h*0.05)" },
    pin = true
})

hl.window_rule({
    match = { tag = tag_sys_settings },
    opacity = "0.96"
})

hl.window_rule({
    match = { tag = tag_browser },
    opacity = "1 override 0.92 override 1.0 override"
})

hl.window_rule({
    match = { tag = tag_user_app },
    opacity = "1 override 0.92 override 1.0 override"
})

hl.window_rule({
    match = { tag = tag_popup },
    opacity = "0.812"
})

-- Steam
hl.window_rule({
    match = { class = [[^(steam)$]], title = [[^(Steam Big Picture Mode)$]] },
    monitor = "DP-1",
    workspace = "name:steam",
    tile = true,
    fullscreen = true,
    center = true,
    size = { "(monitor_w*1)", "(monitor_h*1)" }
})

hl.workspace_rule({ workspace = "name:steam", no_rounding = true, no_border = true, persistent = false, gaps_out = 0 })

-- Steam game
hl.window_rule({
    match = { class = [[^(steam_app_.*)$]] },
    workspace = "name:steam",
    monitor = "DP-1"
})

-- bars
hl.layer_rule({
    match = { namespace = "waybar" },
    ignore_alpha = 0.18,
    blur = true
})

hl.layer_rule({
    match = { namespace = "quickshell" },
    blur = true
})

-- swaync
hl.layer_rule({
    match = { namespace = "swaync-control-center" },
    ignore_alpha = 0.5,
    blur = true
})

hl.layer_rule({
    match = { namespace = "swaync-notification-window" },
    ignore_alpha = 0.5,
    blur = true
})

-- fuzzel (app launcher)
hl.layer_rule({
    match = { namespace = "launcher" },
    ignore_alpha = 0.1,
    blur = true,
    dim_around = true,
    animation = "popin"
})

-- fuzzel (but for picking stuff)
hl.layer_rule({
    match = { namespace = "picker" },
    ignore_alpha = 0.1,
    blur = true,
    dim_around = true,
    animation = "slide"
})
