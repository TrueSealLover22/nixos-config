-- Serpantinum shell controls

-- Serpantinum shell controls

local mainMod = "SUPER"

-- Application launcher
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("serpantinum msg toggle launcher"))

-- System control panel
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("serpantinum msg toggle system"))

-- Clipboard history
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("serpantinum msg toggle clipboard"))

-- Music player
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("serpantinum msg toggle music"))

-- Wallpaper selector
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("serpantinum msg toggle wallpaper"))

-- Calendar
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("serpantinum msg toggle calendar"))

-- Network controls
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("serpantinum msg toggle network"))

-- Volume controls
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd("serpantinum msg toggle volume"))

-- Keybinding cheatsheet
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("serpantinum msg toggle settings"))

-- Serpantinum screenshot shortcuts

hl.bind("PRINT", hl.dsp.exec_cmd("serpantinum screenshot"))

hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("serpantinum screenshot --edit"))

hl.bind("SUPER + PRINT", hl.dsp.exec_cmd("serpantinum screenshot --full"))

hl.bind("SUPER + SHIFT + PRINT", hl.dsp.exec_cmd("serpantinum screenshot --full --edit"))

for i = 1, 10 do
	hl.bind(mainMod .. " + " .. (i % 10), hl.dsp.exec_cmd("serpantinum msg workspace " .. i))
	hl.bind(mainMod .. " + SHIFT + " .. (i % 10), hl.dsp.exec_cmd("serpantinum msg workspace " .. i .. " move"))
end

-- True fullscreen (hides status bars and borders; fills the entire monitor)
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }), {
	description = "Toggle Fullscreen",
})

-- Maximize (fills the workspace area while keeping bars and borders visible)
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }), {
	description = "Toggle Maximize",
})

-- Promote focused window to master
hl.bind(mainMod .. " + Return", hl.dsp.layout("swapwithmaster"))

-- Cycle focus through the stack
hl.bind(mainMod .. " + J", hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + K", hl.dsp.layout("cycleprev"))

-- Move the window up/down the stack
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("swapnext"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.layout("swapprev"))

-- Add / remove masters
hl.bind(mainMod .. " + I", hl.dsp.layout("addmaster"))
hl.bind(mainMod .. " + D", hl.dsp.layout("removemaster"))

-- Resize the master area
hl.bind(mainMod .. " + H", hl.dsp.layout("mfact -0.05"))
hl.bind(mainMod .. " + L", hl.dsp.layout("mfact +0.05"))

-- Focus the master window
hl.bind(mainMod .. " + CTRL + M", hl.dsp.layout("focusmaster"))

-- Screen brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5%"), { locked = true, repeating = true })

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true })
