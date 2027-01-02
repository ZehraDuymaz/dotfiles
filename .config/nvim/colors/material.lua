vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "material"

local colors = {
  fg = "#EEFFFF",
  bg = "NONE",
  comment = "#8a8f98",
  string = "#C3E88D",
  number = "#F78C6C",
  boolean = "#ff9cac",
  keyword = "#89DDFF", -- Cyan (for import, from, if, return)
  storage = "#C792EA", -- Magenta (for const, let, var, function)
  function_call = "#82AAFF", -- Blue (for join, express)
  type = "#FFCB6B",
  variable = "#EEFFFF",
  error = "#f07178",

  -- UI Colors
  selection = "#616161",
  panel_bg = "#1a1a1a",
  border = "#444444",
  line_nr = "#424242",
  line_nr_active = "#848484",
}

local highlights = {
  Normal = { fg = colors.fg, bg = colors.bg },
  Comment = { fg = colors.comment, italic = true },
  String = { fg = colors.string },
  Number = { fg = colors.number },
  Boolean = { fg = colors.boolean },
  Keyword = { fg = colors.keyword, italic = true },
  Function = { fg = colors.function_call },
  Type = { fg = colors.type },
  Statement = { fg = colors.storage, italic = true },
  Identifier = { fg = colors.variable },
  Operator = { fg = colors.keyword },
  Constant = { fg = colors.keyword },

  -- UI Elements
  Visual = { bg = colors.selection },
  LineNr = { fg = colors.line_nr },
  CursorLineNr = { fg = colors.line_nr_active, bold = true },
  CursorLine = { bg = "#2A2A2A" },
  Pmenu = { bg = colors.panel_bg, fg = colors.fg },
  PmenuSel = { bg = "#000000", fg = "#80CBC4" },
  TelescopeBorder = { fg = colors.border },
  TelescopeNormal = { bg = colors.bg },

  -- Treesitter specific overrides to match VS Code exactly
  ["@variable"] = { fg = colors.variable },
  ["@property"] = { fg = colors.variable }, -- Keeps properties like .meta and .dirname white
  ["@function.call"] = { fg = colors.function_call },
  ["@constructor"] = { fg = colors.type },

  -- Splitting up keywords to match Safe Material italics and colors
  ["@keyword"] = { fg = colors.storage, italic = true }, -- Catch-all for const, let, var (Magenta)
  ["@keyword.import"] = { fg = colors.keyword, italic = true }, -- import, from (Cyan)
  ["@keyword.export"] = { fg = colors.keyword, italic = true }, -- export (Cyan)
  ["@keyword.control"] = { fg = colors.keyword, italic = true }, -- if, else, return (Cyan)
  ["@keyword.conditional"] = { fg = colors.keyword, italic = true },
  ["@keyword.repeat"] = { fg = colors.keyword, italic = true },
  ["@keyword.modifier"] = { fg = colors.storage, italic = true }, -- async, static (Magenta)
  ["@type.qualifier"] = { fg = colors.storage, italic = true },
  ["@variable.builtin"] = { fg = colors.keyword, italic = true },
}

for group, style in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, style)
end
