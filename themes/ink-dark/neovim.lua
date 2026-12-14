-- Ink Dark for LazyVim: the Landmark rules (Tonsky-style) on Ink neutrals.
-- Colour only for definitions (blue), values (green), comments (yellow), annotations (purple).
local p = {
  bg = "#0e0e0d", bg2 = "#161615", fg = "#e3dccd", muted = "#8a8478", punc = "#77726a",
  rule = "#3a3833", sel = "#2e2c28", accent = "#e8893a", red = "#f75464",
  green = "#9fd38a", yellow = "#f5cd5b", blue = "#71bdff",
}

local function ink()
  vim.cmd("highlight clear")
  vim.o.background = "dark"
  vim.g.colors_name = "ink"
  local set = function(g, o) vim.api.nvim_set_hl(0, g, o) end
  local def, val, com, ann = { fg = "#71bdff" }, { fg = "#9fd38a" }, { fg = "#f5cd5b" }, { fg = "#c99cff" }
  local plain, punc = { fg = p.fg }, { fg = p.punc }

  -- editor UI
  set("Normal", { fg = p.fg, bg = p.bg })
  set("NormalFloat", { fg = p.fg, bg = p.bg })
  set("FloatBorder", { fg = p.fg, bg = p.bg })
  set("WinSeparator", { fg = p.rule })
  set("LineNr", { fg = p.punc })
  set("CursorLineNr", { fg = p.fg })
  set("CursorLine", { bg = p.bg2 })
  set("Visual", { bg = p.sel })
  set("Search", { fg = p.bg, bg = p.fg })
  set("IncSearch", { fg = p.bg, bg = p.accent })
  set("CurSearch", { fg = p.bg, bg = p.accent })
  set("MatchParen", { fg = p.accent, bold = true })
  set("Cursor", { fg = p.bg, bg = p.accent })
  set("Pmenu", { fg = p.fg, bg = p.bg2 })
  set("PmenuSel", { fg = p.bg, bg = p.fg })
  set("StatusLine", { fg = p.fg, bg = p.bg2 })
  set("StatusLineNC", { fg = p.muted, bg = p.bg })
  set("TabLine", { fg = p.muted, bg = p.bg })
  set("TabLineSel", { fg = p.fg, bg = p.bg, underline = true, sp = p.accent })
  set("SignColumn", { bg = p.bg })
  set("NonText", { fg = p.rule })
  set("Whitespace", { fg = p.rule })
  set("Folded", { fg = p.muted, bg = p.bg2 })
  set("Title", { fg = p.fg, bold = true })
  set("Directory", { fg = p.fg })
  set("ErrorMsg", { fg = p.red })
  set("WarningMsg", { fg = p.accent })
  set("DiagnosticError", { fg = p.red })
  set("DiagnosticWarn", { fg = p.accent })
  set("DiagnosticInfo", { fg = p.muted })
  set("DiagnosticHint", { fg = p.muted })
  set("DiagnosticUnderlineError", { undercurl = true, sp = p.red })
  set("DiagnosticUnderlineWarn", { undercurl = true, sp = p.accent })
  set("DiffAdd", { fg = p.green })
  set("DiffDelete", { fg = p.red })
  set("DiffChange", { fg = p.yellow })
  set("Added", { fg = p.green })
  set("Removed", { fg = p.red })
  set("Changed", { fg = p.yellow })

  -- syntax: plain by default
  for _, g in ipairs({ "Identifier", "Statement", "Keyword", "Type", "PreProc", "Special", "Function",
    "@variable", "@keyword", "@type", "@type.builtin", "@function.call", "@function.method.call",
    "@constructor", "@module", "@property", "@variable.member", "@variable.parameter" }) do set(g, plain) end
  for _, g in ipairs({ "Delimiter", "Operator", "@punctuation", "@punctuation.bracket",
    "@punctuation.delimiter", "@operator" }) do set(g, punc) end
  -- the four landmarks
  for _, g in ipairs({ "@function", "@function.method", "@function.definition" }) do set(g, def) end
  for _, g in ipairs({ "String", "Character", "Number", "Float", "Boolean", "Constant", "@string",
    "@number", "@constant", "@constant.builtin" }) do set(g, val) end
  for _, g in ipairs({ "Comment", "@comment", "@comment.documentation" }) do set(g, com) end
  for _, g in ipairs({ "@attribute", "@annotation", "@attribute.java" }) do set(g, ann) end
  set("Error", { fg = p.red })
  set("Todo", { fg = p.bg, bg = p.accent })
end

return {
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = ink },
  },
}
