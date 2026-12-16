# `colorscheme-cycler`

Cycle forward and backward through installed or user-defined colorschemes
using commands or keybindings.

## Commands

* `colorscheme-cycle-next`: Switch to the next colorscheme in the list.
* `colorscheme-cycle-prev`: Switch to the previous colorscheme in the list.

## Options

* `colorscheme-cycler.schemes` (default: `"*"`):
  Comma-separated list of colorschemes to cycle through. Set to `"*"` to
  cycle alphabetically through all available built-in and custom
  colorschemes.

Example in `settings.json`:

```json
{
    "colorscheme-cycler.schemes": "gruvbox, monokai, dracula"
}
```

## Default Keybindings

* `Alt-=`: Next colorscheme
* `Alt--`: Previous colorscheme

To rebind, override them in `~/.config/micro/bindings.json`:

```json
{
    "F8": "command:colorscheme-cycle-next",
    "F7": "command:colorscheme-cycle-prev"
}
```
