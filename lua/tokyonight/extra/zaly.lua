local util = require("tokyonight.util")

local M = {}

--- @param colors ColorScheme
--- @param opts tokyonight.Config
--- @return string
function M.generate(colors, _, opts)
  -- Precompute soft heading backgrounds — the treesitter groups use
  -- `blend_bg(rainbow[i], 0.1)` for each markdown heading level. Rainbow
  -- order is blue, yellow, green, teal, magenta, purple for levels 1-6.
  colors.heading = {
    h1_bg = util.blend_bg(colors.blue, 0.1),
    h2_bg = util.blend_bg(colors.yellow, 0.1),
    h3_bg = util.blend_bg(colors.green, 0.1),
    h4_bg = util.blend_bg(colors.teal, 0.1),
    h5_bg = util.blend_bg(colors.magenta, 0.1),
    h6_bg = util.blend_bg(colors.purple, 0.1),
  }
  local c = colors
  local ret = vim.json.encode({
    ["$schema"] = "https://zaly.dev/schemas/theme.schema.json",
    shiki = opts.style ~= "day" and "tokyo-night" or nil,
    name = "Tokyo Night " .. opts.style:gsub("^%l", string.upper),
    id = "tokyonight-" .. opts.style,

    -- base colors
    fg = c.fg,
    bg = c.bg,
    primary = c.blue,
    accent = c.orange,

    -- text
    muted = c.dark3,
    comment = { fg = c.comment, italic = true },
    quiet = { fg = c.dark3, italic = true, dim = true },
    title = { bold = true, fg = c.blue },
    delim = { fg = c.blue5 },

    -- surface & structure
    ui = { fg = c.fg_float, bg = c.bg_float },
    overlay = { fg = c.fg_float, bg = c.bg_float },
    highlight = { fg = c.fg, bg = c.bg_highlight },

    -- ui primitives
    divider = c.border_highlight,
    selection = { bg = c.bg_visual },
    gutter = c.fg_gutter,
    -- prompt =
    border = c.border_highlight,
    borderTitle = { fg = c.border_highlight, bold = true },

    -- code
    code = { bg = c.bg_dark .. "-1" },

    -- log levels
    success = c.teal,
    info = c.info,
    warn = c.warning,
    error = c.error,

    -- syntax
    syntaxString = { fg = c.green },
    syntaxBoolean = { fg = c.blue1 },
    syntaxNumber = { fg = c.orange },
    syntaxBracket = { fg = c.fg_dark },
    syntaxDelimiter = { fg = c.blue5 },
    syntaxConstant = { fg = c.purple },
    syntaxSpecial = { fg = c.blue1 },
    syntaxField = { fg = "inherit" },
    syntaxFunction = { fg = c.blue },

    mdCode = { bg = c.terminal_black, fg = c.blue },
    mdCodeBlock = { bg = c.bg_dark .. "-1", fg = c.fg },
    mdHeading = { bg = c.heading.h1_bg, bold = true, fg = c.blue },
    mdHeading1 = { bg = c.heading.h1_bg, bold = true, fg = c.blue },
    mdHeading2 = { bg = c.heading.h2_bg, bold = true, fg = c.yellow },
    mdHeading3 = { bg = c.heading.h3_bg, bold = true, fg = c.green },
    mdHeading4 = { bg = c.heading.h4_bg, bold = true, fg = c.teal },
    mdHeading5 = { bg = c.heading.h5_bg, bold = true, fg = c.magenta },
    mdHeading6 = { bg = c.heading.h6_bg, bold = true, fg = c.purple },
    mdHr = { fg = c.orange, bold = true },
    mdLink = { fg = c.teal, underline = true },
    mdListBullet = { fg = c.orange },
    mdListChecked = { fg = c.green1 },
    mdListUnchecked = { fg = c.blue },
    mdQuote = { fg = c.comment, italic = false },
    mdTable = c.orange,
    mdTag = { fg = c.red },
    mdTagDelimiter = { fg = c.blue1 },

    diffAdd = { bg = c.diff.add },
    diffDel = { bg = c.diff.delete },
    diffContext = { bg = c.diff.change },
  }, { indent = "  ", sort_keys = true })
  return ret
end

return M
