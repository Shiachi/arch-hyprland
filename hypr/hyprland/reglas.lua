-- Reglas de sistema
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

-- Reglas de aplicaciones
hl.window_rule({
    name  = "qbittorrent-special",
    match = {
        class = "^(org\\.qbittorrent\\.qBittorrent)$",
    },
    workspace = "special:magic silent",
})

hl.window_rule({
    name  = "onlyoffice-clean",
    match = {
        class = "^(DesktopEditors|ONLYOFFICE)$",
    },
    no_blur = true,
    no_shadow = true,
})
