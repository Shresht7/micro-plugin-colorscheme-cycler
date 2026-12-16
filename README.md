# 🎨 `colorscheme-cycler` - micro plugin

A micro plugin to cycle through colorschemes

![Demo GIF](./demo.gif)

---

## Installation

1. Clone this repository into micro's plugin folder (`~/.config/micro/plug/`)
2. Restart micro to load the plugin
3. Use the commands or keybindings to cycle colorschemes

---

## Usage

### Default Keybindings

- <kbd>Alt</kbd>+<kbd>=</kbd> Next ColorScheme
- <kbd>Alt</kbd>+<kbd>-</kbd> Prev ColorScheme

> [!TIP]
> You can rebind the keys in micro's settings (`~/.config/micro/bindings.json`)
> ```json
> {
>   "Ctrl-=": "command:colorscheme-cycle-next",
>   "Ctrl--": "command:colorscheme-cycle-prev"
> }
> ```

## Configuration

By default, it cycles through all available colorschemes (default: `"*"`).

To specify a list of schemes to cycle through in a specific order, set the `colorscheme-cycler.schemes` option in your config, like:
```json
{
    "colorscheme-cycler.schemes": "gruvbox, monokai, twilight, dracula"
}
```

## Help

Use `help colorscheme-cycler` to view the built-in help for this plugin

---

## License

[MIT](./LICENSE)

---

## Reference

- [Micro Plugin Docs][micro-plugin-docs]
- [Micro Built-ins](https://github.com/micro-editor/micro/tree/master/runtime)
- [Updated Plugins for Micro v2](https://github.com/micro-editor/updated-plugins)
- [micro-plugin-dev][micro-plugin-dev]

[micro-github]: https://github.com/micro-editor/micro
[micro-plugin-docs]: https://github.com/micro-editor/micro/blob/master/runtime/help/plugins.md
[micro-plugin-dev]: https://github.com/Shresht7/micro-plugin-dev
[Lua-Extension]: https://marketplace.visualstudio.com/items?itemName=sumneko.lua
