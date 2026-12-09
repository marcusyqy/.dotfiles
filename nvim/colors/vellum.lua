-- Vellum: a warm archival parchment light colorscheme with fountain-pen ink accents.
-- Configure with vim.g.vellum before calling :colorscheme vellum.
vim.cmd.highlight("clear")

if vim.fn.exists("syntax_on") == 1 then
  vim.cmd.syntax("reset")
end

vim.o.background = "light"
vim.g.colors_name = "vellum"

local defaults = {
  transparent = false,
  terminal_colors = true,
  borderless = false,
  styles = {
    comments = { italic = true },
    functions = {},
    keywords = {},
    types = {},
    headings = { bold = true },
    matches = { underline = true },
  },
  palette = {
    bg = "#faf6ec",
    bg_alt = "#f2ecde",
    bg_soft = "#eae2d0",
    bg_high = "#ddd3bd",
    fg = "#2b2723",
    fg_dim = "#5c554c",
    comment = "#786f61",
    gutter = "#998f7e",
    border = "#c4b89f",
    selection = "#dae5e6",
    cursor = "#8c4a1c",
    search_bg = "#d9a326",
    inc_search_bg = "#9a3f0e",
    red = "#b03a2e",
    hard_red = "#be2d25",
    orange = "#9a3f0e",
    yellow = "#9a5b00",
    green = "#4a6e2c",
    teal = "#1f6c66",
    blue = "#2b5c8a",
    purple = "#794378",
    diff_add_bg = "#e4ecd9",
    diff_change_bg = "#dee7ef",
    diff_delete_bg = "#f4dfdc",
    diff_text_bg = "#efe1bd",
  },
  highlights = {},
}

local opts = vim.tbl_deep_extend("force", defaults, vim.g.vellum or {})
local c = opts.palette

local function maybe_transparent(color)
  if opts.transparent then
    return "NONE"
  end
  return color
end

local function style(name, extra)
  return vim.tbl_deep_extend("force", opts.styles[name] or {}, extra or {})
end

local function hi(group, val)
  vim.api.nvim_set_hl(0, group, val)
end

-- Core UI
hi("Normal", { fg = c.fg, bg = maybe_transparent(c.bg) })
hi("NormalNC", { fg = c.fg, bg = maybe_transparent(c.bg) })
hi("NormalFloat", { fg = c.fg, bg = maybe_transparent(c.bg_alt) })
hi("FloatBorder", { fg = c.border, bg = maybe_transparent(c.bg_alt) })
hi("FloatTitle", style("headings", { fg = c.yellow, bg = maybe_transparent(c.bg_alt) }))
hi("ColorColumn", { bg = maybe_transparent(c.bg_alt) })
hi("Conceal", { fg = c.fg_dim })
hi("Cursor", { fg = c.bg, bg = c.cursor })
hi("lCursor", { fg = c.bg, bg = c.cursor })
hi("CursorIM", { fg = c.bg, bg = c.cursor })
hi("CursorColumn", { bg = maybe_transparent(c.bg_alt) })
hi("CursorLine", { bg = maybe_transparent(c.bg_alt) })
hi("Directory", { fg = c.blue })
hi("EndOfBuffer", { fg = c.bg })
hi("ErrorMsg", { fg = c.hard_red, bold = true })
hi("FoldColumn", { fg = c.gutter, bg = maybe_transparent(c.bg) })
hi("Folded", { fg = c.fg_dim, bg = maybe_transparent(c.bg_soft) })
hi("LineNr", { fg = c.gutter })
hi("CursorLineNr", style("headings", { fg = c.yellow, bg = maybe_transparent(c.bg_alt) }))
hi("MatchParen", style("matches", { fg = c.orange, bg = c.bg_high, bold = true }))
hi("ModeMsg", style("headings", { fg = c.green }))
hi("MoreMsg", { fg = c.green })
hi("NonText", { fg = c.gutter })
hi("Pmenu", { fg = c.fg, bg = c.bg_soft })
hi("PmenuSel", { fg = c.bg, bg = c.blue })
hi("PmenuSbar", { bg = c.bg_high })
hi("PmenuThumb", { bg = c.gutter })
hi("PmenuMatch", { fg = c.orange, bold = true })
hi("PmenuMatchSel", { fg = c.bg, bg = c.blue, bold = true })
hi("Question", { fg = c.teal })
hi("QuickFixLine", style("headings", { bg = c.bg_high }))
hi("Search", { fg = c.fg, bg = c.search_bg, bold = true })
hi("IncSearch", { fg = c.bg, bg = c.inc_search_bg, bold = true })
hi("CurSearch", { fg = c.bg, bg = c.inc_search_bg, bold = true })
hi("Substitute", { fg = c.bg, bg = c.inc_search_bg, bold = true })
hi("SignColumn", { fg = c.gutter, bg = maybe_transparent(c.bg) })
hi("SpecialKey", { fg = c.gutter })
hi("SpellBad", { sp = c.hard_red, undercurl = true })
hi("SpellCap", { sp = c.blue, undercurl = true })
hi("SpellLocal", { sp = c.teal, undercurl = true })
hi("SpellRare", { sp = c.purple, undercurl = true })
hi("StatusLine", { fg = c.fg, bg = c.bg_high })
hi("StatusLineNC", { fg = c.fg_dim, bg = c.bg_soft })
hi("TabLine", { fg = c.fg_dim, bg = c.bg_alt })
hi("TabLineFill", { bg = maybe_transparent(c.bg) })
hi("TabLineSel", style("headings", { fg = c.fg, bg = c.bg_high }))
hi("Title", style("headings", { fg = c.yellow }))
hi("VertSplit", { fg = c.border })
hi("Visual", { bg = c.selection })
hi("VisualNOS", { bg = c.selection })
hi("WarningMsg", { fg = c.yellow, bold = true })
hi("Whitespace", { fg = c.border })
hi("WildMenu", { fg = c.bg, bg = c.blue })
hi("WinBar", { fg = c.fg, bg = maybe_transparent(c.bg) })
hi("WinBarNC", { fg = c.fg_dim, bg = maybe_transparent(c.bg) })
hi("WinSeparator", { fg = c.border })

-- Standard Syntax
hi("Comment", style("comments", { fg = c.comment }))
hi("Constant", { fg = c.orange })
hi("String", { fg = c.green })
hi("Character", { fg = c.green })
hi("Number", { fg = c.orange })
hi("Boolean", { fg = c.orange })
hi("Float", { fg = c.orange })
hi("Identifier", { fg = c.fg })
hi("Function", style("functions", { fg = c.teal }))
hi("Statement", style("keywords", { fg = c.red }))
hi("Conditional", style("keywords", { fg = c.red }))
hi("Repeat", style("keywords", { fg = c.red }))
hi("Label", { fg = c.yellow })
hi("Operator", { fg = c.fg_dim })
hi("Keyword", style("keywords", { fg = c.red }))
hi("Exception", style("keywords", { fg = c.red }))
hi("PreProc", { fg = c.purple })
hi("Include", { fg = c.purple })
hi("Define", { fg = c.purple })
hi("Macro", { fg = c.purple })
hi("PreCondit", { fg = c.purple })
hi("Type", style("types", { fg = c.blue }))
hi("StorageClass", style("types", { fg = c.red }))
hi("Structure", style("types", { fg = c.blue }))
hi("Typedef", style("types", { fg = c.blue }))
hi("Special", { fg = c.yellow })
hi("SpecialChar", { fg = c.orange })
hi("Tag", { fg = c.blue })
hi("Delimiter", { fg = c.fg_dim })
hi("SpecialComment", style("headings", { fg = c.comment }))
hi("Debug", { fg = c.hard_red })
hi("Underlined", { fg = c.blue, underline = true })
hi("Ignore", { fg = c.gutter })
hi("Error", { fg = c.hard_red })
hi("Todo", style("headings", { fg = c.fg, bg = c.search_bg }))

-- Diagnostics
hi("DiagnosticError", { fg = c.hard_red })
hi("DiagnosticWarn", { fg = c.yellow, bold = true })
hi("DiagnosticInfo", { fg = c.blue })
hi("DiagnosticHint", { fg = c.teal })
hi("DiagnosticOk", { fg = c.green })
hi("DiagnosticVirtualTextError", { fg = c.hard_red, bg = c.diff_delete_bg })
hi("DiagnosticVirtualTextWarn", { fg = c.yellow, bg = c.diff_text_bg, bold = true })
hi("DiagnosticVirtualTextInfo", { fg = c.blue, bg = c.diff_change_bg })
hi("DiagnosticVirtualTextHint", { fg = c.teal, bg = c.bg_alt })
hi("DiagnosticUnderlineError", { sp = c.hard_red, undercurl = true })
hi("DiagnosticUnderlineWarn", { sp = "#c47400", undercurl = true })
hi("DiagnosticUnderlineInfo", { sp = c.blue, undercurl = true })
hi("DiagnosticUnderlineHint", { sp = c.teal, undercurl = true })
hi("DiagnosticSignError", { fg = c.hard_red })
hi("DiagnosticSignWarn", { fg = c.yellow, bold = true })
hi("DiagnosticSignInfo", { fg = c.blue })
hi("DiagnosticSignHint", { fg = c.teal })
hi("DiagnosticFloatingError", { fg = c.hard_red })
hi("DiagnosticFloatingWarn", { fg = c.yellow, bold = true })
hi("DiagnosticFloatingInfo", { fg = c.blue })
hi("DiagnosticFloatingHint", { fg = c.teal })

-- LSP
hi("LspReferenceText", { bg = c.bg_high })
hi("LspReferenceRead", { bg = c.bg_high })
hi("LspReferenceWrite", { bg = c.bg_high, underline = true })
hi("LspSignatureActiveParameter", { fg = c.orange, bold = true })
hi("LspInlayHint", { fg = c.gutter, bg = c.bg_alt, italic = true })

-- Diffs
hi("DiffAdd", { fg = c.green, bg = c.diff_add_bg })
hi("DiffChange", { fg = c.blue, bg = c.diff_change_bg })
hi("DiffDelete", { fg = c.red, bg = c.diff_delete_bg })
hi("DiffText", { fg = c.yellow, bg = c.diff_text_bg })
hi("Added", { fg = c.green })
hi("Changed", { fg = c.blue })
hi("Removed", { fg = c.red })
hi("diffAdded", { fg = c.green })
hi("diffChanged", { fg = c.blue })
hi("diffRemoved", { fg = c.red })

-- Treesitter
hi("@comment", { link = "Comment" })
hi("@comment.todo", { fg = c.fg, bg = c.search_bg, bold = true })
hi("@comment.note", { fg = c.bg, bg = c.blue, bold = true })
hi("@comment.warning", { fg = c.bg, bg = c.yellow, bold = true })
hi("@comment.error", { fg = c.bg, bg = c.hard_red, bold = true })
hi("@constant", { link = "Constant" })
hi("@constant.builtin", { fg = c.orange })
hi("@constant.macro", { fg = c.purple })
hi("@string", { link = "String" })
hi("@string.escape", { fg = c.orange })
hi("@string.regexp", { fg = c.yellow })
hi("@string.special", { fg = c.yellow })
hi("@string.special.url", { fg = c.blue, underline = true })
hi("@character", { link = "Character" })
hi("@number", { link = "Number" })
hi("@number.float", { link = "Float" })
hi("@boolean", { link = "Boolean" })
hi("@variable", { fg = c.fg })
hi("@variable.builtin", { fg = c.yellow })
hi("@variable.parameter", { fg = c.fg })
hi("@variable.member", { fg = c.fg })
hi("@function", { link = "Function" })
hi("@function.builtin", { fg = c.teal })
hi("@function.call", { fg = c.teal })
hi("@function.method", { fg = c.teal })
hi("@function.method.call", { fg = c.teal })
hi("@function.macro", { fg = c.purple })
hi("@keyword", { link = "Keyword" })
hi("@keyword.return", style("keywords", { fg = c.red }))
hi("@keyword.operator", { fg = c.red })
hi("@keyword.directive", { fg = c.purple })
hi("@keyword.import", { fg = c.purple })
hi("@operator", { link = "Operator" })
hi("@type", { link = "Type" })
hi("@type.builtin", { fg = c.blue })
hi("@type.definition", { fg = c.blue })
hi("@attribute", { fg = c.purple })
hi("@property", { fg = c.fg })
hi("@field", { fg = c.fg })
hi("@parameter", { fg = c.fg })
hi("@punctuation", { fg = c.fg_dim })
hi("@punctuation.bracket", { fg = c.fg_dim })
hi("@punctuation.delimiter", { fg = c.fg_dim })
hi("@punctuation.special", { fg = c.yellow })
hi("@constructor", { fg = c.blue })
hi("@module", { fg = c.blue })
hi("@namespace", { fg = c.blue })
hi("@label", { fg = c.yellow })
hi("@tag", { fg = c.blue })
hi("@tag.attribute", { fg = c.teal })
hi("@tag.delimiter", { fg = c.fg_dim })

-- Markup (Markdown, Help, etc.)
hi("@markup.heading", style("headings", { fg = c.red }))
hi("@markup.heading.1", style("headings", { fg = c.red }))
hi("@markup.heading.2", style("headings", { fg = c.orange }))
hi("@markup.heading.3", style("headings", { fg = c.yellow }))
hi("@markup.heading.4", style("headings", { fg = c.teal }))
hi("@markup.heading.5", style("headings", { fg = c.blue }))
hi("@markup.heading.6", style("headings", { fg = c.purple }))
hi("@markup.strong", { bold = true })
hi("@markup.italic", { italic = true })
hi("@markup.strikethrough", { strikethrough = true })
hi("@markup.underline", { underline = true })
hi("@markup.quote", { fg = c.fg_dim, italic = true })
hi("@markup.raw", { fg = c.green, bg = c.bg_alt })
hi("@markup.link", { fg = c.blue })
hi("@markup.link.label", { fg = c.teal })
hi("@markup.link.url", { fg = c.blue, underline = true })
hi("@markup.list", { fg = c.yellow })
hi("@diff.plus", { fg = c.green })
hi("@diff.minus", { fg = c.red })
hi("@diff.delta", { fg = c.blue })

-- LSP Semantic Token links
hi("@lsp.type.namespace", { link = "@module" })
hi("@lsp.type.type", { link = "@type" })
hi("@lsp.type.class", { link = "@type" })
hi("@lsp.type.enum", { link = "@type" })
hi("@lsp.type.interface", { link = "@type" })
hi("@lsp.type.struct", { link = "@type" })
hi("@lsp.type.parameter", { link = "@variable.parameter" })
hi("@lsp.type.variable", { link = "@variable" })
hi("@lsp.type.property", { link = "@property" })
hi("@lsp.type.enumMember", { link = "@constant" })
hi("@lsp.type.function", { link = "@function" })
hi("@lsp.type.method", { link = "@function.method" })
hi("@lsp.type.macro", { link = "@function.macro" })
hi("@lsp.type.decorator", { link = "@attribute" })

-- GitSigns
hi("GitSignsAdd", { fg = c.green })
hi("GitSignsChange", { fg = c.blue })
hi("GitSignsDelete", { fg = c.red })

-- nvim-cmp
hi("CmpItemAbbr", { fg = c.fg })
hi("CmpItemAbbrDeprecated", { fg = c.comment, strikethrough = true })
hi("CmpItemAbbrMatch", style("headings", { fg = c.orange }))
hi("CmpItemAbbrMatchFuzzy", { fg = c.orange })
hi("CmpItemKind", { fg = c.blue })
hi("CmpItemKindFunction", { fg = c.teal })
hi("CmpItemKindMethod", { fg = c.teal })
hi("CmpItemKindKeyword", { fg = c.red })
hi("CmpItemKindVariable", { fg = c.fg })
hi("CmpItemKindConstant", { fg = c.orange })
hi("CmpItemKindClass", { fg = c.blue })
hi("CmpItemKindStruct", { fg = c.blue })
hi("CmpItemKindInterface", { fg = c.blue })
hi("CmpItemKindModule", { fg = c.purple })
hi("CmpItemKindSnippet", { fg = c.green })
hi("CmpItemMenu", { fg = c.comment })

-- Snacks Picker
if opts.borderless then
  hi("SnacksPicker", { fg = c.fg, bg = c.bg_alt })
  hi("SnacksPickerBorder", { fg = c.bg_alt, bg = c.bg_alt })
else
  hi("SnacksPicker", { fg = c.fg, bg = c.bg_alt })
  hi("SnacksPickerBorder", { fg = c.border, bg = c.bg_alt })
end
hi("SnacksPickerTitle", style("headings", { fg = c.yellow, bg = c.bg_alt }))
hi("SnacksPickerMatch", style("headings", { fg = c.orange }))
hi("SnacksPickerPrompt", { fg = c.red, bold = true })
hi("SnacksPickerDir", { fg = c.comment })
hi("SnacksPickerFile", { fg = c.fg })
hi("SnacksPickerSelected", { fg = c.teal, bold = true })
hi("SnacksPickerListCursorLine", { bg = c.bg_high })

-- Oil.nvim
hi("OilDir", { fg = c.blue, bold = true })
hi("OilDirIcon", { fg = c.blue })
hi("OilLink", { fg = c.teal })
hi("OilCreate", { fg = c.green })
hi("OilDelete", { fg = c.red })
hi("OilMove", { fg = c.orange })
hi("OilCopy", { fg = c.purple })
hi("OilChange", { fg = c.yellow })

for group, highlight in pairs(opts.highlights) do
  hi(group, highlight)
end

if opts.terminal_colors then
  vim.g.terminal_color_0 = c.bg
  vim.g.terminal_color_1 = c.red
  vim.g.terminal_color_2 = c.green
  vim.g.terminal_color_3 = c.yellow
  vim.g.terminal_color_4 = c.blue
  vim.g.terminal_color_5 = c.purple
  vim.g.terminal_color_6 = c.teal
  vim.g.terminal_color_7 = c.fg
  vim.g.terminal_color_8 = c.gutter
  vim.g.terminal_color_9 = c.hard_red
  vim.g.terminal_color_10 = c.green
  vim.g.terminal_color_11 = c.orange
  vim.g.terminal_color_12 = c.blue
  vim.g.terminal_color_13 = c.purple
  vim.g.terminal_color_14 = c.teal
  vim.g.terminal_color_15 = "#1a1715"
end
