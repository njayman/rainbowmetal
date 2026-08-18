-- Generates kitty/rainbowmetal.conf from lua/rainbowmetal/palette.lua.
-- Run with: nvim --headless -l scripts/generate_kitty.lua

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

local lines = {
	"# rainbowmetal",
	"background " .. c.bg,
	"foreground " .. c.fg,
	"cursor " .. c.cursor,
	"cursor_text_color " .. c.bg,
	"selection_background " .. c.selection_bg,
	"selection_foreground " .. c.selection_fg,
}
for i, hex in ipairs(ansi) do
	lines[#lines + 1] = ("color%d %s"):format(i - 1, hex)
end

local out = dir .. "/../kitty/rainbowmetal.conf"
local f = assert(io.open(out, "w"))
f:write(table.concat(lines, "\n"), "\n")
f:close()
print("wrote " .. out)
