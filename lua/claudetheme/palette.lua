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

-- "Claude Code" variant — matches the newer Claude Code macOS app.
-- Neutral-dark chrome (cooler, less warm-brown than claude-desktop) with a
-- blue interactive accent, sampled directly from the app. Built as a merge
-- over base+muted so any key left unspecified falls back to a valid value
-- (never nil) — keeps groups.lua/plugins.lua working unchanged.
local claude_code = vim.tbl_extend("force", base, muted, {
  -- Neutral-dark surfaces (sampled from the app)
  bg = "#20201e",            -- main canvas
  bg_dark = "#191917",       -- deeper: terminal black, fills
  bg_float = "#262624",      -- floats/popups (lighter than canvas, like the app)
  bg_highlight = "#2a2a27",  -- cursorline
  bg_popup = "#262624",
  bg_search = "#29333f",     -- cool blue-tinted search highlight
  bg_sidebar = "#262624",    -- panels (app sidebar is lighter than canvas)
  bg_statusline = "#1c1c1a",
  bg_visual = "#313740",     -- cool selection
  bg_code = "#262624",
  fg = "#e3e1d9",            -- primary text
  fg_dark = "#c3c2b7",       -- secondary text
  fg_gutter = "#4f4e48",     -- line numbers
  fg_sidebar = "#9a988e",
  cursor = "#e3e1d9",
  selection = "#313740",
  comment = "#73716a",
  border = "#313130",
  -- Blue interactive accent (the app's new signature). clay kept as a named
  -- key for compatibility, but it is no longer the UI accent.
  accent = "#4aa3ef",
  clay = "#d97757",
  -- Syntax — more vivid, echoing the app's hues. NOTE: the token-to-hue
  -- mapping is this theme's existing scheme (shared groups.lua), just recolored
  -- — e.g. functions stay on the 'purple' key, types/links on 'cyan'.
  red = "#e0685a",
  orange = "#e8924a",
  yellow = "#d0a85a",
  green = "#86c05c",
  mint = "#5fc0a8",
  cyan = "#5caef0",          -- types/links (drives @type, links; the app's blue)
  blue = "#4a9ae8",
  purple = "#a98df2",
  pink = "#df8a6c",
  lavender = "#9090c8",
  manilla = "#ecdcbb",
  error = "#e35d54",
  warning = "#d0a85a",
  info = "#5caef0",
  hint = "#5fc0a8",
  git_add = "#86c05c",
  git_change = "#d0a85a",
  git_delete = "#e35d54",
})

-- Get palette (dark only)
-- opts.variant == "claude-code" returns the Claude Code app variant.
-- opts.vivid = true gives slightly more saturated syntax (default variant only).
function M.get_palette(style, opts)
  opts = opts or {}
  if opts.variant == "claude-code" then
    return claude_code
  end
  local syntax = opts.vivid and vivid or muted
  return vim.tbl_extend("force", base, syntax)
end

return M
