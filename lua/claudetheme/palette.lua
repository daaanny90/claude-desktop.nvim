-- Claude Desktop Color Palette
-- Extracted from Claude Desktop app (dark theme)
-- Warm, earthy tones with a slight parchment undertone

local M = {}

-- Base palette - Claude's warm dark UI
local base = {
  -- Backgrounds (Claude's warm grays with slight yellow/green undertone)
  bg = "#2f2f2d",           -- bg-000: main editor background
  bg_dark = "#1f1e1d",      -- bg-200: deeper background
  bg_float = "#252523",     -- bg-100: floating windows, popups
  bg_highlight = "#363633", -- slightly lighter than bg for cursorline
  bg_popup = "#252523",     -- bg-100: popup menus
  bg_search = "#3d3826",    -- warm search highlight
  bg_sidebar = "#252523",   -- bg-100: sidebar/neo-tree
  bg_statusline = "#252523", -- bg-100: status line
  bg_visual = "#3a3a35",    -- selection background
  bg_code = "#262624",      -- claude-background-color: code blocks

  -- Foreground (Claude's warm off-whites)
  fg = "#f5f4ef",           -- claude-text-100: primary text
  fg_dark = "#c1bfb5",      -- text-200: secondary text
  fg_gutter = "#6c6a60",    -- border-300 base: line numbers
  fg_sidebar = "#a6a39a",   -- claude-secondary-color
  cursor = "#f5f4ef",
  selection = "#3d3d38",

  -- Comments
  comment = "#8a8780",      -- warm gray between fg_gutter and fg_dark

  -- Borders (Claude's subtle warm borders)
  border = "#4a4940",       -- derived from border vars

  -- Diff colors (warm tinted)
  diff_add = "#1a2a1a",
  diff_change = "#2a2a1a",
  diff_delete = "#2a1a1a",
  diff_text = "#333320",

  -- Claude's named accent
  clay = "#d97757",         -- claude-accent-clay

  none = "NONE",
}

-- Muted syntax colors (default) - warm, earthy, matching Claude's aesthetic
local muted = {
  red = "#d97757",          -- clay: Claude's signature accent
  orange = "#d4a27f",       -- kraft: warm orange/tan
  yellow = "#c1a855",       -- warm gold
  green = "#65bb30",        -- success-000: Claude's green
  mint = "#7ab89a",         -- soft mint
  cyan = "#74abe2",         -- accent-000: Claude's blue
  blue = "#5b8ac4",         -- slightly muted blue
  purple = "#9b86f4",       -- accent-pro-000: Claude's purple
  pink = "#cb775b",         -- book-cloth: warm pink/salmon
  lavender = "#8a8ab8",     -- soft lavender
  manilla = "#eadbbb",      -- manilla: light warm accent

  error = "#dd5252",        -- danger-100
  warning = "#c1a855",      -- warm gold
  info = "#74abe2",         -- accent-000: Claude's blue
  hint = "#7ab89a",         -- soft mint

  git_add = "#65bb30",      -- success
  git_change = "#c1a855",   -- warm gold
  git_delete = "#dd5252",   -- danger
}

-- Vivid syntax colors (~15% more saturated)
local vivid = {
  red = "#e06840",          -- more saturated clay
  orange = "#dfa87a",       -- brighter kraft
  yellow = "#d4b545",       -- brighter gold
  green = "#5dcc25",        -- brighter green
  mint = "#6ecfa8",         -- brighter mint
  cyan = "#5db8f0",         -- brighter blue
  blue = "#4d92dd",         -- brighter blue
  purple = "#a88cff",       -- brighter purple
  pink = "#d86d4d",         -- brighter salmon
  lavender = "#9696d0",     -- brighter lavender
  manilla = "#f0e0c0",      -- brighter manilla

  error = "#e84545",
  warning = "#d4b545",
  info = "#5db8f0",
  hint = "#6ecfa8",

  git_add = "#5dcc25",
  git_change = "#d4b545",
  git_delete = "#e84545",
}

-- Get palette (dark only, matching Claude Desktop)
-- opts.vivid = true for slightly more saturated syntax colors
function M.get_palette(style, opts)
  opts = opts or {}
  local syntax = opts.vivid and vivid or muted
  return vim.tbl_extend("force", base, syntax)
end

return M
