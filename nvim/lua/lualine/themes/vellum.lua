-- Matching lualine statusline for the Vellum warm parchment palette.
local c = {
  bg = "#faf6ec",
  bg_alt = "#f2ecde",
  bg_soft = "#eae2d0",
  bg_high = "#ddd3bd",
  fg = "#2b2723",
  fg_dim = "#5c554c",
  comment = "#786f61",
  red = "#b03a2e",
  orange = "#9a3f0e",
  yellow = "#6e4700",
  green = "#4a6e2c",
  teal = "#1f6c66",
  blue = "#2b5c8a",
  purple = "#794378",
}

c = vim.tbl_deep_extend("force", c, (vim.g.vellum or {}).palette or {})

local defaults = {
  bold = false,
}
local opts = vim.tbl_deep_extend("force", defaults, vim.g.vellum_lualine or {})
local bold_string_opt = opts.bold and "bold" or ""

return {
  normal = {
    a = { fg = c.bg, bg = c.blue, gui = bold_string_opt },
    b = { fg = c.blue, bg = c.bg_high },
    c = { fg = c.fg, bg = c.bg_soft },
  },
  insert = {
    a = { fg = c.bg, bg = c.teal, gui = bold_string_opt },
    b = { fg = c.teal, bg = c.bg_high },
    c = { fg = c.fg, bg = c.bg_soft },
  },
  visual = {
    a = { fg = c.bg, bg = c.purple, gui = bold_string_opt },
    b = { fg = c.purple, bg = c.bg_high },
    c = { fg = c.fg, bg = c.bg_soft },
  },
  replace = {
    a = { fg = c.bg, bg = c.red, gui = bold_string_opt },
    b = { fg = c.red, bg = c.bg_high },
    c = { fg = c.fg, bg = c.bg_soft },
  },
  command = {
    a = { fg = c.bg, bg = c.orange, gui = bold_string_opt },
    b = { fg = c.orange, bg = c.bg_high },
    c = { fg = c.fg, bg = c.bg_soft },
  },
  terminal = {
    a = { fg = c.bg, bg = c.green, gui = bold_string_opt },
    b = { fg = c.green, bg = c.bg_high },
    c = { fg = c.fg, bg = c.bg_soft },
  },
  inactive = {
    a = { fg = c.fg_dim, bg = c.bg_high },
    b = { fg = c.fg_dim, bg = c.bg_high },
    c = { fg = c.fg_dim, bg = c.bg_soft },
  },
}
