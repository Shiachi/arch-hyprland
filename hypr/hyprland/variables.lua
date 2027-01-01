-- GPU
hl.env("AQ_DRM_DEVICES", "/dev/dri/igpu:/dev/dri/dgpu")
hl.env("LIBVA_DRIVER_NAME", "radeonsi")

-- Wayland
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("GDK_BACKEND", "wayland,x11,*")

-- Aplicaciones y Flatpak
local current_xdg = os.getenv("XDG_DATA_DIRS") or "/usr/local/share:/usr/share"
local flatpak_xdg = os.getenv("HOME") .. "/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share"
if not string.find(current_xdg, "flatpak/exports/share", 1, true) then
    hl.env("XDG_DATA_DIRS", flatpak_xdg .. ":" .. current_xdg)
end

-- Temas y Qt
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("XDG_MENU_PREFIX", "plasma-")

-- Cursor
hl.env("XCURSOR_THEME", "scm-elaina-3c6a9c9f")
hl.env("XCURSOR_SIZE", "32")
hl.env("HYPRCURSOR_THEME", "scm-elaina-3c6a9c9f")
hl.env("HYPRCURSOR_SIZE", "32")
