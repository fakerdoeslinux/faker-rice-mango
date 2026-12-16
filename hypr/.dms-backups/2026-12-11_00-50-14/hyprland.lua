-- Pixel Blue: Hyprland 0.57+ Lua configuration.
-- Hyprland stays upstream; pixel-control is the Rust helper layer.

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
        col = {
            active_border = "rgb(8ab4f8)",
            inactive_border = "rgb(202124)",
        },
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },
    decoration = {
        rounding = 12,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 0.96,
        shadow = { enabled = true, range = 8, render_power = 3, color = "rgba(00000066)" },
        blur = { enabled = true, size = 4, passes = 2, vibrancy = 0.12 },
    },
    animations = { enabled = true },
    dwindle = { preserve_split = true },
    master = { new_status = "master" },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        background_color = "rgb(0b0f14)",
    },
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0,
        touchpad = { natural_scroll = false, tap_to_click = true },
    },
})

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("MOZ_ENABLE_WAYLAND", "1")

hl.on("hyprland.start", function()
    hl.exec_cmd("swaybg -c '#0b0f14'")
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaync")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE")
    hl.exec_cmd("hypridle")
end)

local mod = "SUPER"
local term = "kitty"

-- Omarchy-inspired system plane, with web-app bindings intentionally omitted.
hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(term))
hl.bind(mod .. " + SPACE", hl.dsp.exec_cmd("rofi -show drun -theme ~/.config/rofi/pixel.rasi"))
hl.bind(mod .. " + ALT + SPACE", hl.dsp.exec_cmd("pixel-control settings"))
hl.bind(mod .. " + ESCAPE", hl.dsp.exec_cmd("pixel-control power"))
hl.bind(mod .. " + W", hl.dsp.window.close())
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + F", hl.dsp.exec_cmd("hyprctl dispatch fullscreen 0"))
hl.bind(mod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + L", hl.dsp.exec_cmd("pixel-control layout"))
hl.bind(mod .. " + K", hl.dsp.exec_cmd("pixel-control hotkeys"))
hl.bind(mod .. " + S", hl.dsp.workspace.toggle_special("scratchpad"))
hl.bind(mod .. " + ALT + S", hl.dsp.window.move({ workspace = "special:scratchpad" }))

-- Panels and device controls.
hl.bind(mod .. " + CTRL + A", hl.dsp.exec_cmd("pixel-control audio"))
hl.bind(mod .. " + CTRL + B", hl.dsp.exec_cmd("pixel-control bluetooth"))
hl.bind(mod .. " + CTRL + N", hl.dsp.exec_cmd("pixel-control wifi"))
hl.bind(mod .. " + CTRL + D", hl.dsp.exec_cmd("pixel-control display"))
hl.bind(mod .. " + CTRL + P", hl.dsp.exec_cmd("pixel-control power"))
hl.bind(mod .. " + CTRL + C", hl.dsp.exec_cmd("pixel-control screenshot"))

-- Requested rectangular screenshot shortcut.
hl.bind(mod .. " + SHIFT + Z", hl.dsp.exec_cmd("pixel-control screenshot"))

-- App plane.
hl.bind(mod .. " + SHIFT + RETURN", hl.dsp.exec_cmd("chromium"))
hl.bind(mod .. " + SHIFT + F", hl.dsp.exec_cmd("dolphin"))
hl.bind(mod .. " + SHIFT + T", hl.dsp.exec_cmd("kitty -e btop"))
hl.bind(mod .. " + SHIFT + N", hl.dsp.exec_cmd("kitty -e nvim"))

for i = 1, 9 do
    hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
    hl.bind(mod .. " + SHIFT + ALT + " .. i, hl.dsp.window.move({ workspace = i, silent = true }))
end
hl.bind(mod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(mod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))
hl.bind(mod .. " + TAB", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))

for _, direction in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mod .. " + " .. direction, hl.dsp.focus({ direction = direction }))
    hl.bind(mod .. " + SHIFT + " .. direction, hl.dsp.window.swap({ direction = direction }))
end

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("ALT + TAB", hl.dsp.exec_cmd("hyprctl dispatch cyclenext"))
hl.bind(mod .. " + M", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.exit()'"))
