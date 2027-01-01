--     _   _            _   _ _            
--    | \ | |          | | | (_)           
--    |  \| | ___  ___ | | | |_ _ __ ___   
--    | . ` |/ _ \/ _ \| | | | | '_ ` _ \  
--    | |\  |  __/ (_) \ \_/ / | | | | | | 
--    \_| \_/\___|\___/ \___/|_|_| |_| |_| 

vim.api.nvim_set_hl(0, "Normal", { fg = "#e3e2e0", bg = "#121413" })
vim.api.nvim_set_hl(0, "Cursor", { bg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#1f201f" })
vim.api.nvim_set_hl(0, "CursorColumn", { bg = "#1f201f" })
vim.api.nvim_set_hl(0, "CursorLineNR", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "LineNr", { fg = "#464746" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "#121413" })

vim.api.nvim_set_hl(0, "Visual", { bg = "#3b4a42", fg = "#25342d" })
vim.api.nvim_set_hl(0, "VisualNOS", { bg = "#292a29" })

vim.api.nvim_set_hl(0, "Search", { bg = "#b9cbc0", fg = "#25342d" })
vim.api.nvim_set_hl(0, "IncSearch", { bg = "#b3ccbf", fg = "#121413" })
vim.api.nvim_set_hl(0, "CurSearch", { bg = "#b9cbc0", fg = "#25342d" })

vim.api.nvim_set_hl(0, "MatchParen", { bg = "#343534", fg = "#b9cbc0", bold = true })

vim.api.nvim_set_hl(0, "Comment", { fg = "#91918f", italic = true })
vim.api.nvim_set_hl(0, "Todo", { fg = "#b9cbc0", bold = true })

vim.api.nvim_set_hl(0, "Constant", { fg = "#b3ccbf" })
vim.api.nvim_set_hl(0, "String", { fg = "#bfc9c2" })
vim.api.nvim_set_hl(0, "Character", { fg = "#bfc9c2" })
vim.api.nvim_set_hl(0, "Number", { fg = "#b3ccbf" })
vim.api.nvim_set_hl(0, "Boolean", { fg = "#b3ccbf" })
vim.api.nvim_set_hl(0, "Float", { fg = "#b3ccbf" })

vim.api.nvim_set_hl(0, "Identifier", { fg = "#e3e2e0" })
vim.api.nvim_set_hl(0, "Function", { fg = "#b9cbc0" })

vim.api.nvim_set_hl(0, "Statement", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Conditional", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Repeat", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Label", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Operator", { fg = "#e3e2e0" })
vim.api.nvim_set_hl(0, "Keyword", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Exception", { fg = "#ffb4ab" })

vim.api.nvim_set_hl(0, "PreProc", { fg = "#b3ccbf" })
vim.api.nvim_set_hl(0, "Include", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Define", { fg = "#b3ccbf" })
vim.api.nvim_set_hl(0, "Macro", { fg = "#b3ccbf" })
vim.api.nvim_set_hl(0, "PreCondit", { fg = "#ffb4ab" })

vim.api.nvim_set_hl(0, "Type", { fg = "#bfc9c2" })
vim.api.nvim_set_hl(0, "StorageClass", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Structure", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Typedef", { fg = "#bfc9c2" })

vim.api.nvim_set_hl(0, "Special", { fg = "#b3ccbf" })
vim.api.nvim_set_hl(0, "SpecialChar", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Tag", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Delimiter", { fg = "#91918f" })
vim.api.nvim_set_hl(0, "Debug", { fg = "#ffb4ab" })

vim.api.nvim_set_hl(0, "Underlined", { underline = true, fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "Error", { fg = "#ffb4ab", bg = "#121413" })
vim.api.nvim_set_hl(0, "ErrorMsg", { fg = "#ffb4ab", bold = true })
vim.api.nvim_set_hl(0, "WarningMsg", { fg = "#b3ccbf" })

vim.api.nvim_set_hl(0, "NonText", { fg = "#464746" })
vim.api.nvim_set_hl(0, "Whitespace", { fg = "#464746" })
vim.api.nvim_set_hl(0, "SpecialKey", { fg = "#464746" })

vim.api.nvim_set_hl(0, "Title", { fg = "#b9cbc0", bold = true })
vim.api.nvim_set_hl(0, "Directory", { fg = "#b9cbc0" })

vim.api.nvim_set_hl(0, "Pmenu", { fg = "#e3e2e0", bg = "#1f201f" })
vim.api.nvim_set_hl(0, "PmenuSel", { fg = "#25342d", bg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "PmenuSbar", { bg = "#292a29" })
vim.api.nvim_set_hl(0, "PmenuThumb", { bg = "#464746" })

vim.api.nvim_set_hl(0, "StatusLine", { fg = "#e3e2e0", bg = "#292a29" })
vim.api.nvim_set_hl(0, "StatusLineNC", { fg = "#91918f", bg = "#1f201f" })
vim.api.nvim_set_hl(0, "TabLine", { fg = "#91918f", bg = "#1f201f" })
vim.api.nvim_set_hl(0, "TabLineSel", { fg = "#25342d", bg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "TabLineFill", { bg = "#121413" })

vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#e3e2e0", bg = "#1f201f" })
vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#464746" })
vim.api.nvim_set_hl(0, "VertSplit", { fg = "#464746" })

vim.api.nvim_set_hl(0, "Folded", { fg = "#91918f", bg = "#1f201f" })
vim.api.nvim_set_hl(0, "FoldColumn", { fg = "#464746", bg = "#121413" })

vim.api.nvim_set_hl(0, "DiffAdd", { bg = "#1f201f", fg = "#4caf50" })
vim.api.nvim_set_hl(0, "DiffChange", { bg = "#1f201f", fg = "#b3ccbf" })
vim.api.nvim_set_hl(0, "DiffDelete", { bg = "#1f201f", fg = "#ffb4ab" })
vim.api.nvim_set_hl(0, "DiffText", { bg = "#3b4a42", fg = "#25342d" })

vim.api.nvim_set_hl(0, "SpellBad", { undercurl = true, sp = "#ffb4ab" })
vim.api.nvim_set_hl(0, "SpellCap", { undercurl = true, sp = "#b9cbc0" })
vim.api.nvim_set_hl(0, "SpellLocal", { undercurl = true, sp = "#bfc9c2" })
vim.api.nvim_set_hl(0, "SpellRare", { undercurl = true, sp = "#b3ccbf" })

vim.api.nvim_set_hl(0, "DiagnosticError", { fg = "#ffb4ab" })
vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = "#e8c766" })
vim.api.nvim_set_hl(0, "DiagnosticInfo", { fg = "#b9cbc0" })
vim.api.nvim_set_hl(0, "DiagnosticHint", { fg = "#91918f" })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = "#ffb4ab" })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = "#e8c766" })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineInfo", { undercurl = true, sp = "#b9cbc0" })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineHint", { undercurl = true, sp = "#91918f" })

vim.api.nvim_set_hl(0, "LspReferenceText", { bg = "#292a29" })
vim.api.nvim_set_hl(0, "LspReferenceRead", { bg = "#292a29" })
vim.api.nvim_set_hl(0, "LspReferenceWrite", { bg = "#292a29" })

vim.api.nvim_set_hl(0, "NvimTreeNormal", { fg = "#e3e2e0", bg = "#121413" })
vim.api.nvim_set_hl(0, "NvimTreeIndentMarker", { fg = "#464746" })
vim.api.nvim_set_hl(0, "NvimTreeGitDirty", { fg = "#e8c766" })
vim.api.nvim_set_hl(0, "NvimTreeGitNew", { fg = "#4caf50" })
vim.api.nvim_set_hl(0, "NvimTreeGitDeleted", { fg = "#ffb4ab" })

vim.g.colors_name = "matugen"
