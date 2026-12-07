-- Recolors an installed Colloid dark theme (black tweak) into rainbowmetal.
-- Colloid is GPL-3.0, so the output is built locally and never committed here.
--
--   nvim --headless -l scripts/derive_colloid.lua gtk     ~/.themes/Colloid-Dark      ~/.themes/Rainbowmetal-Dark
--   nvim --headless -l scripts/derive_colloid.lua kvantum ~/.config/Kvantum/Colloid   ~/.config/Kvantum/Rainbowmetal
--
-- ponytail: plain hex remap of Colloid's compiled colors; a Colloid release that
-- changes its palette needs this map updated (unmapped colors pass through).

local dir = debug.getinfo(1, "S").source:match("^@(.*)/")
local c = dofile(dir .. "/../lua/rainbowmetal/palette.lua")
local mode, src, dst = arg[1], arg[2], arg[3]
assert(mode == "gtk" or mode == "kvantum", "usage: derive_colloid.lua gtk|kvantum SRC DST")
assert(src and dst, "usage: derive_colloid.lua gtk|kvantum SRC DST")

local map = {
	-- surfaces
	["#030303"] = c.bg, ["#0f0f0f"] = c.bg, ["#1a1a1a"] = c.bg,
	["#121212"] = c.bg_alt, ["#1e1e1e"] = c.bg_alt, ["#202020"] = c.bg_alt, ["#242424"] = c.bg_alt,
	["#282828"] = c.bg_visual, ["#2b2b2b"] = c.bg_visual, ["#2c2c2c"] = c.bg_visual,
	["#2e2e2e"] = c.bg_visual, ["#323232"] = c.bg_visual, ["#31363b"] = c.bg_visual,
	["#3c3c3c"] = c.bright_black, ["#414141"] = c.bright_black, ["#454545"] = c.bright_black,
	["#474747"] = c.bright_black, ["#4d4d4d"] = c.bright_black,
	["#535353"] = c.dim, ["#565656"] = c.dim, ["#5a5a5a"] = c.dim, ["#5e5c64"] = c.dim,
	["#666666"] = c.dim, ["#696969"] = c.dim, ["#787878"] = c.dim, ["#888888"] = c.dim,
	-- text
	["#ffffff"] = c.fg, ["#dfdfdf"] = c.fg, ["#c1c1c1"] = c.fg, ["#c0bfbc"] = c.fg, ["#989898"] = c.dim,
	["#efefef"] = c.bright_white, ["#eff0f1"] = c.bright_white, ["#fcfcfc"] = c.bright_white,
	-- accent (matches sway's focused border)
	["#5b9bf8"] = c.red, ["#3c84f7"] = c.red_dark, ["#8cb9fa"] = c.red_light,
	-- semantic
	["#f44336"] = c.red_light, ["#f04a50"] = c.red_light, ["#e53935"] = c.red_light,
	["#ffd600"] = c.yellow, ["#fbc02d"] = c.yellow,
	["#66bb6a"] = c.green, ["#2ec27e"] = c.green, ["#27a66c"] = c.green_dark,
	["#5bd3f8"] = c.cyan, ["#93cee9"] = c.blue_light, ["#3daee9"] = c.blue, ["#4285f4"] = c.blue,
	["#1c71d8"] = c.blue, ["#2861c6"] = c.blue_dark, ["#0057ae"] = c.blue_dark,
	["#ba68c8"] = c.purple, ["#b74aff"] = c.purple, ["#e040fb"] = c.magenta, ["#ce8cd7"] = c.purple_light,
	["#ff8a65"] = c.orange,
	-- titlebar buttons
	["#fd5f51"] = c.red, ["#fdbe04"] = c.yellow, ["#38c76a"] = c.green,
}

local fr, fg_, fb = c.fg:match("#(%x%x)(%x%x)(%x%x)")
local fg_rgb = ("%d, %d, %d"):format(tonumber(fr, 16), tonumber(fg_, 16), tonumber(fb, 16))

local function recolor(s)
	s = s:gsub("#%x%x%x%x%x%x", function(h)
		return map[h:lower()]
	end)
	return (s:gsub("rgba%(%s*255,%s*255,%s*255,", "rgba(" .. fg_rgb .. ","))
end

local function sh(cmd)
	assert(os.execute(cmd), cmd)
end

sh(("rm -rf %q && mkdir -p %q"):format(dst, dst))
if mode == "gtk" then
	sh(("cp -r %q/gtk-3.0 %q/gtk-4.0 %q/"):format(src, src, dst))
	local f = assert(io.open(dst .. "/index.theme", "w"))
	f:write("[Desktop Entry]\nType=X-GNOME-Metatheme\nName=Rainbowmetal-Dark\n\n[X-GNOME-Metatheme]\nGtkTheme=Rainbowmetal-Dark\n")
	f:close()
else
	sh(("cp %q/ColloidDark.kvconfig %q/Rainbowmetal.kvconfig"):format(src, dst))
	sh(("cp %q/ColloidDark.svg %q/Rainbowmetal.svg"):format(src, dst))
end

local p = assert(io.popen(("find %q -type f \\( -name '*.css' -o -name '*.svg' -o -name '*.kvconfig' \\)"):format(dst)))
local n = 0
for path in p:lines() do
	local f = assert(io.open(path, "rb"))
	local s = f:read("a")
	f:close()
	f = assert(io.open(path, "wb"))
	f:write(recolor(s))
	f:close()
	n = n + 1
end
p:close()
print(("recolored %d files into %s"):format(n, dst))
