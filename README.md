# claude-desktop.nvim

A warm dark Neovim colorscheme that matches the [Claude Desktop](https://claude.ai) app's dark theme. Built for visual consistency when running Claude Code and Neovim side by side.

Colors were extracted directly from the Claude Desktop app's CSS — the same warm backgrounds, earthy accents, and muted tones you see in the app.

Includes matching **tmux** and **iTerm2** color presets for a fully consistent terminal experience.

## Variants

Two dark variants, each with matching tmux + iTerm2 presets:

- **`claude-desktop`** *(default)* — warm, earthy palette matching the Claude Desktop app.
- **`claude-code`** — neutral-dark palette with a blue accent, matching the newer **Claude Code** macOS app (cooler, higher-contrast chrome; brighter syntax).

```lua
vim.cmd.colorscheme("claude-desktop") -- or "claude-code"
```

## Screenshots

**Neovim with claude-desktop theme:**

![claude-desktop theme in Neovim](assets/claude_theme.png)

**Side by side with Claude Desktop app:**

![Split view with Claude Desktop](assets/claude_desktop_split.png)

**iTerm2 color preset:**

![iTerm2 theme](assets/iterm_theme.png)

## Palette

| Role | Color | Hex |
|------|-------|-----|
| Background | ![#2f2f2d](https://placehold.co/16x16/2f2f2d/2f2f2d) | `#2f2f2d` |
| Foreground | ![#f5f4ef](https://placehold.co/16x16/f5f4ef/f5f4ef) | `#f5f4ef` |
| Clay (accent) | ![#d97757](https://placehold.co/16x16/d97757/d97757) | `#d97757` |
| Green | ![#65bb30](https://placehold.co/16x16/65bb30/65bb30) | `#65bb30` |
| Gold | ![#c1a855](https://placehold.co/16x16/c1a855/c1a855) | `#c1a855` |
| Blue | ![#74abe2](https://placehold.co/16x16/74abe2/74abe2) | `#74abe2` |
| Purple | ![#9b86f4](https://placehold.co/16x16/9b86f4/9b86f4) | `#9b86f4` |
| Mint | ![#7ab89a](https://placehold.co/16x16/7ab89a/7ab89a) | `#7ab89a` |
| Manilla | ![#eadbbb](https://placehold.co/16x16/eadbbb/eadbbb) | `#eadbbb` |

## Features

- Color palette extracted from Claude Desktop app's dark theme CSS
- Treesitter and LSP semantic token highlights
- 30+ plugin integrations (Telescope, Neo-tree, nvim-cmp, blink.cmp, gitsigns, which-key, lazy.nvim, mason, bufferline, lualine, notify, flash, mini.nvim, trouble, dap-ui, noice, and more)
- Lualine theme (auto-discovered)
- Two syntax modes: **muted** (default) and **vivid** (~15% more saturation)
- Transparent background support
- Matching tmux theme and iTerm2 color preset

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "daaanny90/claude-desktop.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("claudetheme").setup({})
    vim.cmd.colorscheme("claude-desktop")
  end,
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "daaanny90/claude-desktop.nvim",
  config = function()
    require("claudetheme").setup({})
    vim.cmd.colorscheme("claude-desktop")
  end,
}
```

### Manual

Clone the repository into your Neovim packages directory:

```bash
git clone https://github.com/daaanny90/claude-desktop.nvim \
  ~/.local/share/nvim/site/pack/plugins/start/claude-desktop.nvim
```

Then add to your `init.lua`:

```lua
require("claudetheme").setup({})
vim.cmd.colorscheme("claude-desktop")
```

## Configuration

All options with their defaults:

```lua
require("claudetheme").setup({
  transparent = false,     -- transparent background (requires terminal transparency)
  vivid = false,           -- slightly more saturated syntax colors (~15%)
  italic_comments = true,  -- italic style for comments
  bold_keywords = false,   -- bold style for keywords
  terminal_colors = true,  -- set terminal ANSI colors
  dim_inactive = false,    -- dim inactive windows
  lualine_bold = false,    -- bold mode indicator in lualine
})
```

> **Note on transparency:** When `transparent = true`, the editor background becomes transparent so your terminal's background shows through. Some highlight groups (floating windows, popups) keep their background for readability. Your terminal emulator must support transparency for this to have any effect.

## Lualine

The lualine theme is auto-discovered when the colorscheme is active. If you want to set it explicitly:

```lua
require("lualine").setup({
  options = {
    theme = "claude-desktop",
  },
})
```

## Extras

### iTerm2 Color Preset

Import `extras/claude-desktop.itermcolors` in iTerm2:

1. Open **iTerm2** → Settings → Profiles → Colors
2. Click **Color Presets...** → **Import...**
3. Select `extras/claude-desktop.itermcolors` (or `extras/claude-code.itermcolors` for the Claude Code variant)
4. Select it from the **Color Presets...** dropdown

### tmux Theme

Source `extras/claude-desktop.tmux` in your tmux config:

```tmux
source-file /path/to/claude-desktop.nvim/extras/claude-desktop.tmux
# or, for the Claude Code variant:
# source-file /path/to/claude-desktop.nvim/extras/claude-code.tmux
```

The tmux theme includes a minimal status-right with date and time. Customize it to add your own system info scripts:

```tmux
# Example: add your own status modules
set -g status-right "#(~/.config/tmux/battery.sh) | %d.%m. %H:%M "
```

## Supported Plugins

<details>
<summary>Click to expand full list</summary>

- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)
- [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua)
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- [blink.cmp](https://github.com/Saghen/blink.cmp)
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- [which-key.nvim](https://github.com/folke/which-key.nvim)
- [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [mason.nvim](https://github.com/williamboman/mason.nvim)
- [noice.nvim](https://github.com/folke/noice.nvim)
- [nvim-notify](https://github.com/rcarriga/nvim-notify)
- [flash.nvim](https://github.com/folke/flash.nvim)
- [leap.nvim](https://github.com/ggandor/leap.nvim)
- [trouble.nvim](https://github.com/folke/trouble.nvim)
- [todo-comments.nvim](https://github.com/folke/todo-comments.nvim)
- [nvim-dap](https://github.com/mfussenegger/nvim-dap)
- [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui)
- [aerial.nvim](https://github.com/stevearc/aerial.nvim)
- [nvim-navic](https://github.com/SmiteshP/nvim-navic)
- [lspsaga.nvim](https://github.com/nvimdev/lspsaga.nvim)
- [mini.nvim](https://github.com/echasnovski/mini.nvim)
- [dashboard-nvim](https://github.com/nvimdev/dashboard-nvim)
- [alpha-nvim](https://github.com/goolord/alpha-nvim)
- [nvim-spectre](https://github.com/nvim-pack/nvim-spectre)
- [nvim-scrollbar](https://github.com/petertriho/nvim-scrollbar)
- [vim-illuminate](https://github.com/RRethy/vim-illuminate)
- [nvim-ufo](https://github.com/kevinhwang91/nvim-ufo)

</details>

## License

MIT
