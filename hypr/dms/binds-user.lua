-- Omarchy keybind layout for DMS on Hyprland, adapted to the apps installed here.
-- dms/binds.lua is intentionally empty: this file is the single source of binds.

local mod = "SUPER"

-- === Applications (Omarchy layout) ===
hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd("ghostty"))
hl.bind(mod .. " + SHIFT + RETURN", hl.dsp.exec_cmd("chromium"))
hl.bind(mod .. " + SHIFT + B", hl.dsp.exec_cmd("chromium"))
hl.bind(mod .. " + SHIFT + F", hl.dsp.exec_cmd("dolphin"))
hl.bind(mod .. " + SHIFT + T", hl.dsp.exec_cmd("ghostty -e btop"))
hl.bind(mod .. " + SHIFT + M", hl.dsp.exec_cmd([[dms ipc call dash toggle media]]))

-- === Windows ===
hl.bind(mod .. " + W", hl.dsp.window.close())
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mod .. " + ALT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "set" }))
hl.bind(mod .. " + CTRL + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + P", hl.dsp.window.pseudo())
-- Omarchy: pop the focused window into sticky floating mode, and toggle it back.
-- Use the Lua dispatchers directly: Hyprland 0.57's `hyprctl dispatch` path
-- is Lua-backed, so a shell command here does not reach the native dispatcher.
hl.bind(mod .. " + O", function()
	local w = hl.get_active_window()
	if not w then return end
	if w.floating then
		hl.dispatch(hl.dsp.window.pin({ action = "unset" }))
		hl.dispatch(hl.dsp.window.float({ action = "unset" }))
	else
		hl.dispatch(hl.dsp.window.float({ action = "set" }))
		hl.dispatch(hl.dsp.window.pin({ action = "set" }))
	end
end, { description = "Toggle sticky floating" })
hl.bind(mod .. " + G", hl.dsp.group.toggle())
hl.bind(mod .. " + ALT + G", hl.dsp.window.move({ out_of_group = true }))
hl.bind(mod .. " + SHIFT + W", hl.dsp.exec_cmd("dms ipc call window-rules toggle"))

-- === Focus and movement ===
hl.bind(mod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "d" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mod .. " + SHIFT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mod .. " + SHIFT + down", hl.dsp.window.move({ direction = "d" }))
hl.bind(mod .. " + SHIFT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mod .. " + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind("ALT + TAB", hl.dsp.exec_cmd("hyprctl dispatch cyclenext"))
hl.bind("ALT + SHIFT + TAB", hl.dsp.exec_cmd("hyprctl dispatch cyclenext prev"))
hl.bind("CTRL + ALT + TAB", hl.dsp.exec_cmd("hyprctl dispatch focusmonitor +1"))
hl.bind("CTRL + ALT + SHIFT + TAB", hl.dsp.exec_cmd("hyprctl dispatch focusmonitor -1"))

-- === Workspaces ===
for i = 1, 9 do
	hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
	hl.bind(mod .. " + SHIFT + ALT + " .. i, hl.dsp.window.move({ workspace = i, silent = true }))
end
hl.bind(mod .. " + 0", hl.dsp.focus({ workspace = "10" }))
hl.bind(mod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = "10" }))
hl.bind(mod .. " + TAB", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mod .. " + SHIFT + ALT + left", hl.dsp.exec_cmd("hyprctl dispatch movecurrentworkspacetomonitor l"))
hl.bind(mod .. " + SHIFT + ALT + right", hl.dsp.exec_cmd("hyprctl dispatch movecurrentworkspacetomonitor r"))
hl.bind(mod .. " + SHIFT + ALT + up", hl.dsp.exec_cmd("hyprctl dispatch movecurrentworkspacetomonitor u"))
hl.bind(mod .. " + SHIFT + ALT + down", hl.dsp.exec_cmd("hyprctl dispatch movecurrentworkspacetomonitor d"))

-- === Scratchpad ===
hl.bind(mod .. " + S", hl.dsp.workspace.toggle_special())
hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special", follow = false }))

-- === Shell menus and system ===
hl.bind(mod .. " + SPACE", hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
hl.bind(mod .. " + ALT + SPACE", hl.dsp.exec_cmd([[dms ipc call dash toggle ""]]))
hl.bind(mod .. " + ESCAPE", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))
hl.bind(mod .. " + K", hl.dsp.exec_cmd("dms ipc call keybinds toggle hyprland"))
hl.bind(mod .. " + SHIFT + Slash", hl.dsp.exec_cmd("dms ipc call keybinds toggle hyprland"))
hl.bind(mod .. " + CTRL + L", hl.dsp.exec_cmd("dms ipc call lock lock"))
hl.bind(mod .. " + ALT + L", hl.dsp.exec_cmd("dms ipc call lock lock"))
hl.bind(mod .. " + SHIFT + E", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))
hl.bind(mod .. " + X", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))
hl.bind(mod .. " + V", hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
hl.bind(mod .. " + comma", hl.dsp.exec_cmd("dms ipc call settings focusOrToggle"))
hl.bind(mod .. " + A", hl.dsp.exec_cmd("dms ipc call control-center toggle"))
hl.bind(mod .. " + N", hl.dsp.exec_cmd("dms ipc call notepad toggle"))
hl.bind(mod .. " + Y", hl.dsp.exec_cmd("dms ipc call dash toggle wallpaper"))
hl.bind(mod .. " + D", hl.dsp.exec_cmd([[dms ipc call dash toggle ""]]))
hl.bind(mod .. " + ALT + N", hl.dsp.exec_cmd("dms ipc call night toggle"))
hl.bind(mod .. " + ALT + I", hl.dsp.exec_cmd("dms ipc call inhibit toggle"))
hl.bind(mod .. " + ALT + R", hl.dsp.exec_cmd("dms ipc call workspace-rename open"))

-- === Screenshots and color ===
hl.bind(mod .. " + SHIFT + Z", hl.dsp.exec_cmd("dms screenshot"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("dms screenshot full"))
hl.bind("ALT + Print", hl.dsp.exec_cmd("dms screenshot window"))
hl.bind(mod .. " + PRINT", hl.dsp.exec_cmd("dms ipc call color-picker toggle"))
hl.bind(mod .. " + SHIFT + C", hl.dsp.exec_cmd("dms ipc call color-picker toggle"))

-- === Audio and brightness ===
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("dms ipc call audio increment 3"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("dms ipc call audio decrement 3"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("dms ipc call audio mute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("dms ipc call audio micmute"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("dms ipc call mpris previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("dms ipc call mpris next"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd([[dms ipc call brightness increment 5 ""]]), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd([[dms ipc call brightness decrement 5 ""]]), { locked = true, repeating = true })

-- === Mouse ===
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window" })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

-- === Touchpad ===
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
