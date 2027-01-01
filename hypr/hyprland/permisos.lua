-- Permisos

hl.config({ ecosystem = { enforce_permissions = true } })

hl.permission({ binary = "/usr/bin/grimblast", type = "screencopy", mode = "allow" })
hl.permission({ binary = "/usr/bin/grim", type = "screencopy", mode = "allow" })
hl.permission({ binary = "/usr/lib/xdg-desktop-portal-hyprland", type = "screencopy", mode = "allow" })
