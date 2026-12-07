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

## Desktop (wofi, waybar, GTK, Kvantum)

`nvim --headless -l scripts/generate_desktop.lua` writes:

- `wofi/style.css`: compact launcher. Symlink to `~/.config/wofi/style.css`.
  Set `no_actions=false` in the wofi config to list desktop actions
  (New Window, New Private Window, ...) under each app.
- `gtk/rainbowmetal.css`: `@define-color` for every palette key. Symlink it as
  `~/.config/waybar/colors.css` and use `@red`, `@bg_alt`, ... in waybar styles.

GTK 3/4 and Kvantum themes are recolored from an installed
[Colloid](https://github.com/vinceliuice/Colloid-gtk-theme) dark theme (black
tweak). Colloid is GPL-3.0, so the output is built locally and not shipped here:

```
nvim --headless -l scripts/derive_colloid.lua gtk     ~/.themes/Colloid-Dark    ~/.themes/Rainbowmetal-Dark
nvim --headless -l scripts/derive_colloid.lua kvantum ~/.config/Kvantum/Colloid ~/.config/Kvantum/Rainbowmetal
```

Then select `Rainbowmetal-Dark` as the GTK theme (`gtk-theme-name`,
`GTK_THEME`) and `Rainbowmetal` as the Kvantum theme. Keep the `-Dark` suffix:
WebKitGTK/Tauri apps use it to detect dark mode.

## Credits

Red, blue, yellow, teal, and green base values are taken from
[metalelf0/base16-black-metal-scheme](https://github.com/metalelf0/base16-black-metal-scheme)
(MIT License, Copyright 2020 Andrea Schiavini). `_dark`/`_light` tiers not
present in the source scheme are derived from the sourced value.

## License

MIT. See `LICENSE`.
