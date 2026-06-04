-- Claude Desktop Colorscheme for Neovim
-- Matches Claude Desktop app's dark theme for visual consistency

local M = {}

M.config = {
  transparent = false,
  vivid = false,           -- true = slightly more saturated syntax colors
  italic_comments = true,
  bold_keywords = false,
  terminal_colors = true,
  hide_inactive_statusline = false,
  dim_inactive = false,
  lualine_bold = false,
}

---@param opts? table
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

function M.load(variant)
  variant = variant or M.config.style

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = variant == "claude-code" and "claude-code" or "claude-desktop"

  local palette = require("claudetheme.palette").get_palette("dark", {
    vivid = M.config.vivid,
    variant = variant,
  })

  require("claudetheme.groups").setup(palette, M.config)
  require("claudetheme.plugins").setup(palette, M.config)

  if M.config.terminal_colors then
    M.set_terminal_colors(palette)
  end

  if M.config.dim_inactive then
    vim.api.nvim_create_autocmd("WinEnter", {
      callback = function()
        vim.wo.winhighlight = ""
      end,
    })
    vim.api.nvim_create_autocmd("WinLeave", {
      callback = function()
        vim.wo.winhighlight = "Normal:NormalNC"
      end,
    })
  end
end

function M.set_terminal_colors(p)
  vim.g.terminal_color_0 = p.bg_dark
  vim.g.terminal_color_1 = p.red
  vim.g.terminal_color_2 = p.green
  vim.g.terminal_color_3 = p.yellow
  vim.g.terminal_color_4 = p.blue
  vim.g.terminal_color_5 = p.purple
  vim.g.terminal_color_6 = p.cyan
  vim.g.terminal_color_7 = p.fg
  vim.g.terminal_color_8 = p.fg_gutter
  vim.g.terminal_color_9 = p.orange
  vim.g.terminal_color_10 = p.mint
  vim.g.terminal_color_11 = p.manilla
  vim.g.terminal_color_12 = p.lavender
  vim.g.terminal_color_13 = p.pink
  vim.g.terminal_color_14 = p.cyan
  vim.g.terminal_color_15 = "#FFFFFF"
end

function M.lualine_theme(variant)
  local p = require("claudetheme.palette").get_palette("dark", {
    vivid = M.config.vivid,
    variant = variant or M.config.style,
  })
  local bold = M.config.lualine_bold
  local accent = p.accent or p.clay

  return {
    normal = {
      a = { fg = p.bg, bg = accent, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    insert = {
      a = { fg = p.bg, bg = p.green, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    visual = {
      a = { fg = p.bg, bg = p.purple, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    replace = {
      a = { fg = p.bg, bg = p.error, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    command = {
      a = { fg = p.bg, bg = p.orange, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    terminal = {
      a = { fg = p.bg, bg = p.cyan, bold = bold },
      b = { fg = p.fg, bg = p.bg_highlight },
      c = { fg = p.fg_dark, bg = p.bg_statusline },
    },
    inactive = {
      a = { fg = p.fg_gutter, bg = p.bg_statusline },
      b = { fg = p.fg_gutter, bg = p.bg_statusline },
      c = { fg = p.fg_gutter, bg = p.bg_statusline },
    },
  }
end

function M.palette(variant)
  return require("claudetheme.palette").get_palette("dark", {
    vivid = M.config.vivid,
    variant = variant or M.config.style,
  })
end

return M
