-- Generates ghostty/rainbowmetal from lua/rainbowmetal/palette.lua.
-- Run with: nvim --headless -l scripts/generate_ghostty.lua

local dir = debug.getinfo(1, "S").source:match("^@(.*)/")
local c = dofile(dir .. "/../lua/rainbowmetal/palette.lua")

local ansi = {
	c.black,
	c.red,
	c.green,
	c.yellow,
	c.blue,
	c.magenta,
	c.cyan,
	c.white,
	c.bright_black,
	c.red_light,
	c.green_light,
	c.yellow_light,
	c.blue_light,
	c.magenta_light,
	c.cyan_light,
	c.bright_white,
}

local lines = {}
for i, hex in ipairs(ansi) do
	lines[#lines + 1] = ("palette = %d=%s"):format(i - 1, hex)
end
lines[#lines + 1] = "background = " .. c.bg
lines[#lines + 1] = "foreground = " .. c.fg
lines[#lines + 1] = "cursor-color = " .. c.cursor
lines[#lines + 1] = "cursor-text = " .. c.bg
lines[#lines + 1] = "selection-background = " .. c.selection_bg
lines[#lines + 1] = "selection-foreground = " .. c.selection_fg

local out = dir .. "/../ghostty/rainbowmetal"
local f = assert(io.open(out, "w"))
f:write(table.concat(lines, "\n"), "\n")
f:close()
print("wrote " .. out)
