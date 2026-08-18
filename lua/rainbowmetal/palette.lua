-- rainbowmetal palette: single source of truth for the nvim colorscheme
-- (colors/rainbowmetal.lua) and the ghostty/kitty themes (scripts/generate_*.lua).
-- Pure data, no vim API, so it can be `dofile`'d by a plain lua interpreter too.
--
-- Each accent hue has three tones: "_dark", base, "_light" -- gives the
-- theme depth/hierarchy instead of one flat color per hue.
--
-- red/blue/yellow/teal/green tiers are sourced straight from
-- metalelf0/base16-black-metal-scheme (MIT, Copyright 2020 Andrea
-- Schiavini) variants: each variant pairs a base0A/base0B accent, and
-- base08 (a muted teal) is constant across every single variant, so it
-- doubles as the family's mid tone. See LICENSE for the full notice.

local c = {
	bg = "#000000",
	bg_alt = "#0a0a0a",
	bg_visual = "#161116",
	fg = "#d6d0d6",
	dim = "#6f6a78", -- muted violet-grey, used sparingly (comments, line numbers)

	-- extra syntax accents (outside the 16-color ansi set)
	orange_dark = "#9c6640",
	orange = "#c9895c",
	orange_light = "#e0ac82",
	purple_dark = "#6b5387",
	purple = "#9575b5",
	purple_light = "#b49bd0",

	black = "#000000",
	red_dark = "#79241f", -- venom base0A
	red = "#974b46", -- khold base0A
	red_light = "#bb8a87", -- lightened from khold's base0A
	green_dark = "#5c7066", -- darkened from burzum's base0A
	green = "#99bbaa", -- burzum base0A
	green_light = "#ddeecc", -- burzum base0B
	yellow_dark = "#777755", -- nile base0A
	yellow = "#eecc6c", -- mayhem base0A
	yellow_light = "#f3ecd4", -- mayhem base0B
	blue_dark = "#556677", -- immortal base0A
	blue = "#5f81a5", -- dark-funeral base0A
	blue_light = "#97adc4", -- lightened from dark-funeral's base0A
	teal_dark = "#3e5858", -- darkened from base08
	teal = "#5f8787", -- base08, constant across every variant
	teal_light = "#97b1b1", -- lightened from base08
	magenta_dark = "#833f68",
	magenta = "#b5679d",
	magenta_light = "#cf82b5",
	cyan_dark = "#3f7a91",
	cyan = "#5c9fc2",
	cyan_light = "#74b8d9",
	white = "#d6d0d6",
	bright_black = "#3a3542",
	bright_white = "#efeaef",

	cursor = "#c7b463",
	selection_bg = "#161116",
	selection_fg = "#d6d0d6",
}

return c
