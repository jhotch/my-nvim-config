-- Synthwave '2077 for chroma.nvim
-- Palette ported from the VS Code theme by sachabigou:
--   https://github.com/sachabigou/Synthwave-2077  (GPL-3.0)
-- Install: ~/.config/nvim/lua/themes/synthwave-2077.lua

local M = {}

M.base_30 = {
  -- Backgrounds and surfaces
  black = "#101116", -- editor.background
  darker_black = "#0c0c11", -- sideBar / tab bar
  black2 = "#001420", -- suggest widget / input background
  one_bg = "#16141f",
  one_bg2 = "#251764", -- editor.selectionBackground (#311b92 @ 63%)
  one_bg3 = "#311b92",
  lightbg = "#251764",
  statusline_bg = "#002015", -- statusBar.background
  line = "#311b92",
  pmenu_bg = "#00d4b1",
  folder_bg = "#00d4b1",

  -- Foregrounds
  white = "#eeffff", -- default token color
  light_grey = "#9a99d6",
  grey = "#3a3870",
  grey_fg = "#6766b3", -- comments
  grey_fg2 = "#8584c7",

  -- Reds / pinks
  red = "#ff5370",
  baby_pink = "#ffe0e0", -- keywords
  pink = "#fd7fd9", -- strings

  -- Greens
  green = "#00d482", -- git added, focus border
  vibrant_green = "#00ff9c", -- types / classes

  -- Yellows / orange
  yellow = "#fffd91", -- numbers, constants, parameters
  sun = "#e5ff00", -- editorWarning
  orange = "#f78c6c",

  -- Blues / cyan / teal
  blue = "#6095ff", -- methods
  nord_blue = "#82aaff",
  cyan = "#00fff7", -- active line number
  teal = "#00d4b1", -- editor.foreground, line numbers, cursor

  -- Purples
  purple = "#c792ea",
  dark_purple = "#b267e6",

  -- Extra keys used by the polish below (chroma keeps unknown keys)
  variable = "#62d4b7",
  member = "#a0fffc",
  hot_pink = "#ff5680", -- units, `this`, modules
  magenta = "#ee6dff", -- attributes
  regex = "#89ddff", -- regex, escapes
  css_prop = "#98e3ff",
  violet = "#6200ff", -- lineHighlight base
  electric = "#3700ff", -- git deleted
  lime = "#c3e88d", -- markdown headings
  coral = "#f07178", -- markdown bold/italic
  muted = "#65737e",
  err = "#ff3b3b",
  info = "#6796e6",
  indent_blue = "#0043d4", -- editorIndentGuide
  diff_purple = "#4200ad", -- diffEditor background
}

M.base_16 = {
  base00 = "#101116",
  base01 = "#0c0c11",
  base02 = "#251764",
  base03 = "#6766b3",
  base04 = "#65737e",
  base05 = "#eeffff",
  base06 = "#a0fffc",
  base07 = "#ffffff",
  base08 = "#ff5370",
  base09 = "#fffd91",
  base0A = "#00ff9c",
  base0B = "#fd7fd9",
  base0C = "#89ddff",
  base0D = "#6095ff",
  base0E = "#ffe0e0",
  base0F = "#ff5680",
}

M.type = "dark"

-- Mapping VS Code token colors onto Neovim groups
M.polish_hl = {
  defaults = {
    CursorLine = { bg = { "black", "violet", 30 } }, -- #6200ff4d
    CursorColumn = { bg = { "black", "violet", 30 } },
    LineNr = { fg = "teal" },
    CursorLineNr = { fg = "cyan", bold = true },
    Cursor = { fg = "black", bg = "teal" },
    Visual = { bg = "one_bg2" },
    MatchParen = { fg = "cyan", bg = { "black", "teal", 25 }, bold = true },
    Search = { fg = "black", bg = "yellow" },
    IncSearch = { fg = "black", bg = "hot_pink", bold = true },
    CurSearch = { fg = "black", bg = "hot_pink", bold = true },
    NormalFloat = { fg = "white", bg = "black2" },
    FloatBorder = { fg = "teal", bg = "black2" },
    FloatTitle = { fg = "vibrant_green", bg = "black2", bold = true },
    Pmenu = { fg = "white", bg = "black2" },
    PmenuSel = { bg = { "black2", "green", 22 }, bold = true },
    StatusLine = { fg = "teal", bg = "statusline_bg" },
    WinSeparator = { fg = "line", bold = true },
    Directory = { fg = "teal" },
    Title = { fg = "vibrant_green", bold = true },
    NonText = { fg = { "black", "indent_blue", 45 } },
    Whitespace = { fg = { "black", "indent_blue", 45 } },
    DiffAdd = { bg = { "black", "green", 15 } },
    DiffDelete = { bg = { "black", "red", 15 } },
    DiffChange = { bg = { "black", "diff_purple", 30 } },
    DiffText = { bg = { "black", "diff_purple", 55 } },
  },

  syntax = {
    Comment = { fg = "grey_fg", italic = true },
    Constant = { fg = "yellow" },
    String = { fg = "pink" },
    Character = { fg = "yellow" },
    Number = { fg = "yellow" },
    Boolean = { fg = "yellow" },
    Float = { fg = "yellow" },
    Identifier = { fg = "variable" },
    Function = { fg = "white" },
    Statement = { fg = "baby_pink" },
    Keyword = { fg = "baby_pink" },
    Conditional = { fg = "white" },
    Repeat = { fg = "white" },
    Exception = { fg = "white" },
    Operator = { fg = "white" },
    Label = { fg = "hot_pink" },
    PreProc = { fg = "hot_pink" },
    Include = { fg = "baby_pink" },
    Macro = { fg = "hot_pink" },
    Type = { fg = "vibrant_green" },
    Structure = { fg = "vibrant_green" },
    StorageClass = { fg = "baby_pink" },
    Special = { fg = "regex" },
    SpecialChar = { fg = "regex" },
    Tag = { fg = "baby_pink" },
    Delimiter = { fg = "white" },
    Todo = { fg = "black", bg = "yellow", bold = true },
  },

  treesitter = {
    ["@variable"] = { fg = "variable" },
    ["@variable.builtin"] = { fg = "hot_pink", italic = true },
    ["@variable.parameter"] = { fg = "yellow" },
    ["@variable.member"] = { fg = "member" },
    ["@property"] = { fg = "member" },
    ["@constant"] = { fg = "yellow" },
    ["@constant.builtin"] = { fg = "yellow" },
    ["@module"] = { fg = "hot_pink" },
    ["@label"] = { fg = "hot_pink" },
    ["@string"] = { fg = "pink" },
    ["@string.documentation"] = { fg = "grey_fg", italic = true },
    ["@string.regexp"] = { fg = "regex" },
    ["@string.escape"] = { fg = "regex" },
    ["@string.special.url"] = { fg = "nord_blue", underline = true },
    ["@character"] = { fg = "yellow" },
    ["@number"] = { fg = "yellow" },
    ["@number.float"] = { fg = "yellow" },
    ["@boolean"] = { fg = "yellow" },
    ["@type"] = { fg = "vibrant_green" },
    ["@type.builtin"] = { fg = "vibrant_green", italic = true },
    ["@attribute"] = { fg = "magenta" },
    ["@function"] = { fg = "white" },
    ["@function.builtin"] = { fg = "white", italic = true },
    ["@function.call"] = { fg = "white" },
    ["@function.macro"] = { fg = "hot_pink" },
    ["@function.method"] = { fg = "blue", italic = true },
    ["@function.method.call"] = { fg = "blue" },
    ["@constructor"] = { fg = "blue" },
    ["@constructor.lua"] = { fg = "white" },
    ["@operator"] = { fg = "white" },
    ["@keyword"] = { fg = "baby_pink" },
    ["@keyword.function"] = { fg = "baby_pink" },
    ["@keyword.operator"] = { fg = "baby_pink" },
    ["@keyword.import"] = { fg = "baby_pink" },
    ["@keyword.type"] = { fg = "baby_pink" },
    ["@keyword.modifier"] = { fg = "baby_pink" },
    ["@keyword.return"] = { fg = "white" },
    ["@keyword.conditional"] = { fg = "white" },
    ["@keyword.repeat"] = { fg = "white" },
    ["@keyword.exception"] = { fg = "white" },
    ["@keyword.directive"] = { fg = "hot_pink" },
    ["@punctuation.delimiter"] = { fg = "white" },
    ["@punctuation.bracket"] = { fg = "white" },
    ["@punctuation.special"] = { fg = "regex" },
    ["@comment"] = { fg = "grey_fg", italic = true },
    ["@tag"] = { fg = "baby_pink" },
    ["@tag.attribute"] = { fg = "vibrant_green", italic = true },
    ["@tag.delimiter"] = { fg = "white" },
    ["@property.css"] = { fg = "css_prop" },
    ["@property.scss"] = { fg = "css_prop" },
    ["@type.css"] = { fg = "teal" },
    ["@property.json"] = { fg = "purple" },
    ["@property.jsonc"] = { fg = "purple" },
    ["@property.yaml"] = { fg = "purple" },
    ["@property.toml"] = { fg = "purple" },
    ["@markup.heading"] = { fg = "lime", bold = true },
    ["@markup.strong"] = { fg = "coral", bold = true },
    ["@markup.italic"] = { fg = "coral", italic = true },
    ["@markup.strikethrough"] = { fg = "grey_fg", strikethrough = true },
    ["@markup.quote"] = { fg = "muted", italic = true },
    ["@markup.link"] = { fg = "purple" },
    ["@markup.link.url"] = { fg = "nord_blue", underline = true },
    ["@markup.raw"] = { fg = "purple" },
    ["@markup.list"] = { fg = "hot_pink" },
  },

  semantic_tokens = {
    ["@lsp.type.namespace"] = { fg = "hot_pink" },
    ["@lsp.type.parameter"] = { fg = "yellow" },
    ["@lsp.type.property"] = { fg = "member" },
    ["@lsp.type.method"] = { fg = "blue", italic = true },
    ["@lsp.type.function"] = { fg = "white" },
    ["@lsp.type.class"] = { fg = "vibrant_green" },
    ["@lsp.type.interface"] = { fg = "vibrant_green" },
    ["@lsp.type.enum"] = { fg = "vibrant_green" },
    ["@lsp.type.enumMember"] = { fg = "yellow" },
    ["@lsp.type.decorator"] = { fg = "nord_blue", italic = true },
  },

  lsp = {
    DiagnosticError = { fg = "red" },
    DiagnosticWarn = { fg = "sun" },
    DiagnosticInfo = { fg = "info" },
    DiagnosticHint = { fg = "dark_purple" },
    LspInlayHint = { fg = "grey_fg", bg = "darker_black", italic = true },
  },

  gitsigns = {
    GitSignsAdd = { fg = "green" },
    GitSignsChange = { fg = "purple" },
    GitSignsDelete = { fg = "electric" },
  },

  snacks = {
    SnacksIndent = { fg = { "black", "indent_blue", 45 } },
    SnacksIndentScope = { fg = { "black", "teal", 45 } },
    SnacksDashboardHeader = { fg = "hot_pink", bold = true },
    SnacksDashboardIcon = { fg = "teal" },
    SnacksDashboardKey = { fg = "yellow" },
    SnacksDashboardSpecial = { fg = "vibrant_green" },
    SnacksPickerMatch = { fg = "hot_pink", bold = true },
    SnacksPickerBorder = { fg = "teal", bg = "black2" },
    SnacksPickerTitle = { fg = "vibrant_green", bg = "black2", bold = true },
  },

  ["neo-tree"] = {
    NeoTreeRootName = { fg = "hot_pink", bold = true },
    NeoTreeDirectoryIcon = { fg = "teal" },
    NeoTreeDirectoryName = { fg = "teal" },
    NeoTreeGitAdded = { fg = "green" },
    NeoTreeGitModified = { fg = "green" },
    NeoTreeGitDeleted = { fg = "electric" },
  },

  telescope = {
    TelescopeMatching = { fg = "hot_pink", bold = true },
    TelescopeBorder = { fg = "teal", bg = "black2" },
  },

  cmp = {
    CmpItemAbbrMatch = { fg = "hot_pink", bold = true },
    CmpItemAbbrMatchFuzzy = { fg = "hot_pink" },
    CmpItemKind = { fg = "vibrant_green" },
  },

  whichkey = {
    WhichKey = { fg = "hot_pink" },
    WhichKeyGroup = { fg = "teal" },
  },

  flash = {
    FlashLabel = { fg = "black", bg = "hot_pink", bold = true },
  },
}

return M
