-- Programas y modificador
local mainMod = "SUPER"
local fileManager = "nemo"
local menu = "rofi -show drun"
local kitty_script = "~/.config/hypr/hyprland/scripts/kitty.sh"

-- Aplicaciones y recarga
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(kitty_script))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("~/.config/waybar/scripts/launch.sh"))

-- Ventanas y diseño
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- Foco
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Espacios de trabajo
for i = 1, 10 do
    local key = i % 10 -- 10 -> tecla 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Mouse
hl.bind(mainMod .. " + mouse_down",hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Capturas de pantalla
hl.bind("Print", hl.dsp.exec_cmd("grimblast copysave area output.png"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("grimblast copysave active output.png"))
hl.bind(mainMod .. " + CTRL + P", hl.dsp.exec_cmd("grimblast copy area output.png"))

-- Audio y multimedia
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("playerctl previous"))
