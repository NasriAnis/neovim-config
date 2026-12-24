-- monokai-ink: Monokai-style colors on near-black, recreated from a video screenshot.
-- Try it with `:colorscheme monokai-ink` or <leader>uC. Tweak the palette below, save, and
-- run the command again to see the change.

local c = {
  bg = "#0f100d",
  bg_float = "#151612",
  bg_line = "#171814",
  bg_sel = "#33342e",
  border = "#434341",
  fg = "#f8f7fd",
  fg_dim = "#b9b8b4",
  comment = "#7a7b79",
  linenr = "#747474",
  linenr_cur = "#b5a998",
  pink = "#ee5a8a", -- keywords, struct members, escapes
  cyan = "#68dfe3", -- functions, struct/enum/union
  yellow = "#f6ec72", -- strings, types
  purple = "#9a8de0", -- numbers, constants, macros
  green = "#8fd694",
  orange = "#f79a5e",
  red = "#ef2435", -- cursor
  scope = "#64a49c", -- active indent guide
}

vim.cmd("highlight clear")
vim.o.background = "dark"
vim.o.termguicolors = true
vim.g.colors_name = "monokai-ink"

local groups = {
  -- Editor
  Normal = { fg = c.fg, bg = c.bg },
  NormalFloat = { fg = c.fg, bg = c.bg_float },
  FloatBorder = { fg = c.border, bg = c.bg_float },
  FloatTitle = { fg = c.yellow, bg = c.bg_float, bold = true },
  Cursor = { fg = c.bg, bg = c.red },
  CursorLine = { bg = c.bg_line },
  CursorColumn = { bg = c.bg_line },
  ColorColumn = { bg = c.bg_line },
  LineNr = { fg = c.linenr },
  CursorLineNr = { fg = c.linenr_cur, bold = true },
  SignColumn = { fg = c.linenr },
  FoldColumn = { fg = c.border },
  Folded = { fg = c.comment, bg = c.bg_line },
  EndOfBuffer = { fg = c.bg },
  NonText = { fg = c.border },
  Whitespace = { fg = c.border },
  WinSeparator = { fg = c.border },
  Visual = { bg = c.bg_sel },
  Search = { fg = c.bg, bg = c.yellow },
  IncSearch = { fg = c.bg, bg = c.pink },
  CurSearch = { link = "IncSearch" },
  Substitute = { link = "IncSearch" },
  MatchParen = { fg = c.yellow, bg = c.bg_sel, bold = true },
  Pmenu = { fg = c.fg, bg = c.bg_float },
  PmenuSel = { bg = c.bg_sel, bold = true },
  PmenuMatch = { fg = c.pink },
  PmenuMatchSel = { fg = c.pink },
  PmenuSbar = { bg = c.bg_float },
  PmenuThumb = { bg = c.border },
  StatusLine = { fg = c.fg_dim, bg = c.bg_float },
  StatusLineNC = { fg = c.comment, bg = c.bg_float },
  TabLine = { fg = c.comment, bg = c.bg },
  TabLineSel = { fg = c.fg, bg = c.bg, bold = true, italic = true },
  TabLineFill = { bg = c.bg },
  WinBar = { fg = c.linenr_cur, bold = true },
  WinBarNC = { fg = c.comment },
  Title = { fg = c.pink, bold = true },
  Directory = { fg = c.cyan },
  Question = { fg = c.cyan },
  MoreMsg = { fg = c.cyan },
  ModeMsg = { fg = c.fg_dim },
  ErrorMsg = { fg = c.pink },
  WarningMsg = { fg = c.orange },
  QuickFixLine = { bg = c.bg_sel },
  SpellBad = { sp = c.pink, undercurl = true },
  SpellCap = { sp = c.orange, undercurl = true },
  SpellRare = { sp = c.purple, undercurl = true },
  SpellLocal = { sp = c.cyan, undercurl = true },

  -- Syntax (treesitter's @groups link to these by default)
  Comment = { fg = c.comment, italic = true },
  Constant = { fg = c.purple },
  String = { fg = c.yellow },
  Character = { fg = c.yellow },
  Number = { fg = c.purple },
  Boolean = { fg = c.purple },
  Float = { fg = c.purple },
  Identifier = { fg = c.fg },
  Function = { fg = c.cyan },
  Statement = { fg = c.pink },
  Operator = { fg = c.fg },
  PreProc = { fg = c.pink },
  Macro = { fg = c.purple },
  Type = { fg = c.yellow },
  StorageClass = { fg = c.pink },
  Structure = { fg = c.cyan },
  Typedef = { fg = c.cyan },
  Special = { fg = c.pink },
  SpecialChar = { fg = c.pink },
  Delimiter = { fg = c.fg },
  Underlined = { fg = c.cyan, underline = true },
  Error = { fg = c.pink },
  Todo = { fg = c.bg, bg = c.yellow, bold = true },
  Added = { fg = c.green },
  Changed = { fg = c.orange },
  Removed = { fg = c.pink },

  -- Treesitter
  ["@variable"] = { fg = c.fg },
  ["@variable.builtin"] = { fg = c.purple },
  ["@variable.parameter"] = { fg = c.fg },
  ["@variable.member"] = { fg = c.pink },
  ["@property"] = { fg = c.pink },
  ["@module"] = { fg = c.fg },
  ["@constructor"] = { fg = c.cyan },
  ["@constant"] = { fg = c.purple },
  ["@constant.builtin"] = { fg = c.purple },
  ["@constant.macro"] = { fg = c.purple },
  ["@function.builtin"] = { fg = c.cyan },
  ["@function.macro"] = { fg = c.cyan },
  ["@type.builtin"] = { fg = c.yellow },
  ["@keyword"] = { fg = c.pink },
  ["@keyword.type"] = { fg = c.cyan }, -- struct, enum, union
  ["@keyword.function"] = { fg = c.cyan },
  ["@keyword.operator"] = { fg = c.pink }, -- sizeof
  ["@string.escape"] = { fg = c.pink },
  ["@punctuation"] = { fg = c.fg },
  ["@punctuation.special"] = { fg = c.pink },
  ["@tag"] = { fg = c.pink },
  ["@tag.builtin"] = { fg = c.pink },
  ["@tag.attribute"] = { fg = c.cyan },
  ["@tag.delimiter"] = { fg = c.comment },
  ["@markup.heading"] = { fg = c.pink, bold = true },
  ["@markup.link"] = { fg = c.cyan },
  ["@markup.raw"] = { fg = c.yellow },
  ["@markup.list"] = { fg = c.pink },
  ["@markup.quote"] = { fg = c.comment, italic = true },

  -- LSP
  ["@lsp.type.variable"] = {}, -- keep treesitter's color
  ["@lsp.type.comment"] = {}, -- clangd: inactive #if blocks
  ["@lsp.type.property"] = { link = "@property" },
  ["@lsp.type.macro"] = { link = "Macro" }, -- stderr, AF_INET, NULL
  ["@lsp.type.enumMember"] = { link = "Constant" },
  LspReferenceText = { bg = c.bg_sel },
  LspReferenceRead = { bg = c.bg_sel },
  LspReferenceWrite = { bg = c.bg_sel },
  LspInlayHint = { fg = c.comment, bg = c.bg_line },
  LspSignatureActiveParameter = { fg = c.yellow, bold = true },
  DiagnosticError = { fg = c.pink },
  DiagnosticWarn = { fg = c.orange },
  DiagnosticInfo = { fg = c.cyan },
  DiagnosticHint = { fg = c.purple },
  DiagnosticOk = { fg = c.green },
  DiagnosticUnderlineError = { sp = c.pink, undercurl = true },
  DiagnosticUnderlineWarn = { sp = c.orange, undercurl = true },
  DiagnosticUnderlineInfo = { sp = c.cyan, undercurl = true },
  DiagnosticUnderlineHint = { sp = c.purple, undercurl = true },
  DiagnosticUnnecessary = { fg = c.comment },

  -- Diffs
  DiffAdd = { bg = "#1b2a1c" },
  DiffChange = { bg = "#1b2429" },
  DiffDelete = { bg = "#34171f" },
  DiffText = { bg = "#2b4450" },

  -- Plugins
  SnacksIndent = { fg = "#30312d" },
  SnacksIndentScope = { fg = c.scope },
  SnacksPickerDir = { fg = c.comment },
  SnacksPickerMatch = { fg = c.pink, bold = true },
  SnacksDashboardHeader = { fg = c.pink },
  FlashLabel = { fg = c.bg, bg = c.pink, bold = true },
  TreesitterContext = { bg = c.bg_float },
  WhichKey = { fg = c.cyan },
  WhichKeyGroup = { fg = c.pink },
  WhichKeyDesc = { fg = c.fg },
  NeoTreeNormal = { fg = c.fg_dim, bg = c.bg },
  NeoTreeNormalNC = { fg = c.fg_dim, bg = c.bg },
  NeoTreeRootName = { fg = c.pink, bold = true },
  NeoTreeIndentMarker = { fg = c.border },
  NeoTreeDotfile = { fg = c.comment },
  NeoTreeGitIgnored = { fg = c.comment },
  NeoTreeHiddenByName = { fg = c.comment },
  NeoTreeDimText = { fg = c.comment },
  NeoTreeGitModified = { fg = c.orange },
  NeoTreeGitUntracked = { fg = c.green },
}

for name, hl in pairs(groups) do
  vim.api.nvim_set_hl(0, name, hl)
end

-- :terminal colors
for i, color in ipairs({ c.bg_sel, c.pink, c.green, c.yellow, c.cyan, c.purple, c.cyan, c.fg_dim }) do
  vim.g["terminal_color_" .. (i - 1)] = color
  vim.g["terminal_color_" .. (i + 7)] = color
end
vim.g.terminal_color_8 = c.comment
vim.g.terminal_color_15 = c.fg
