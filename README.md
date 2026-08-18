# rainbowmetal

Black metal aesthetic: pitch black background, matte accent colors. Red, blue,
yellow, teal, and green tones are sourced from the
[base16-black-metal-scheme](https://github.com/metalelf0/base16-black-metal-scheme)
variants (bathory, burzum, dark-funeral, gorgoroth, immortal, khold, marduk,
mayhem, nile, venom) instead of arbitrary hex values.

## Screenshots

| Neovim | Terminal | htop |
| --- | --- | --- |
| ![nvim](images/nvim.png) | ![terminal](images/terminal.png) | ![htop](images/htop.png) |

## Neovim

Requires Neovim >= 0.9 (uses `vim.api.nvim_set_hl`).

lazy.nvim:

```lua
{
  "njayman/rainbowmetal",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("rainbowmetal")
  end,
}
```

Without a plugin manager: symlink or copy this repo into
`~/.config/nvim/pack/rainbowmetal/start/rainbowmetal`, then
`:colorscheme rainbowmetal`.

## Ghostty

Symlink or copy `ghostty/rainbowmetal` into `~/.config/ghostty/themes/`, then
in `~/.config/ghostty/config`:

```
theme = rainbowmetal
```

## Kitty

Symlink or copy `kitty/rainbowmetal.conf` into `~/.config/kitty/themes/`, then
in `~/.config/kitty/kitty.conf`:

```
include themes/rainbowmetal.conf
```

## Credits

Red, blue, yellow, teal, and green base values are taken from
[metalelf0/base16-black-metal-scheme](https://github.com/metalelf0/base16-black-metal-scheme)
(MIT License, Copyright 2020 Andrea Schiavini). `_dark`/`_light` tiers not
present in the source scheme are derived from the sourced value.

## License

MIT. See `LICENSE`.
