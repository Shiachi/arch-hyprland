-- Monitores
local monitor_1 = "HDMI-A-2"
local monitor_2 = "DP-2"

hl.monitor({ output = monitor_1, mode = "highres", position = "0x0", scale = 1 })
hl.monitor({ output = monitor_2, mode = "highres", position = "1920x0", scale = 1 })

-- Espacios de trabajo
for i = 1, 9, 2 do
    hl.workspace_rule({ workspace = tostring(i), monitor = monitor_1, default = (i == 1) })
end

for i = 2, 10, 2 do
    hl.workspace_rule({ workspace = tostring(i), monitor = monitor_2, default = (i == 2) })
end
