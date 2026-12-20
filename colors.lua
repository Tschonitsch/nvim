--     _   _            _   _ _            
--    | \ | |          | | | (_)           
--    |  \| | ___  ___ | | | |_ _ __ ___   
--    | . ` |/ _ \/ _ \| | | | | '_ ` _ \  
--    | |\  |  __/ (_) \ \_/ / | | | | | | 
--    \_| \_/\___|\___/ \___/|_|_| |_| |_| 

vim.api.nvim_set_hl(0, "Normal", { fg = "#e9e1df", bg = "#161312" })
vim.api.nvim_set_hl(0, "Cursor", { bg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#221f1e" })
vim.api.nvim_set_hl(0, "CursorColumn", { bg = "#221f1e" })
vim.api.nvim_set_hl(0, "CursorLineNR", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "LineNr", { fg = "#4a4645" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "#161312" })

vim.api.nvim_set_hl(0, "Visual", { bg = "#58413d", fg = "#402b27" })
vim.api.nvim_set_hl(0, "VisualNOS", { bg = "#2d2928" })

vim.api.nvim_set_hl(0, "Search", { bg = "#e0bfb9", fg = "#402b27" })
vim.api.nvim_set_hl(0, "IncSearch", { bg = "#e7bdb4", fg = "#161312" })
vim.api.nvim_set_hl(0, "CurSearch", { bg = "#e0bfb9", fg = "#402b27" })

vim.api.nvim_set_hl(0, "MatchParen", { bg = "#383433", fg = "#e0bfb9", bold = true })

vim.api.nvim_set_hl(0, "Comment", { fg = "#968f8e", italic = true })
vim.api.nvim_set_hl(0, "Todo", { fg = "#e0bfb9", bold = true })

vim.api.nvim_set_hl(0, "Constant", { fg = "#e7bdb4" })
vim.api.nvim_set_hl(0, "String", { fg = "#d8c2bd" })
vim.api.nvim_set_hl(0, "Character", { fg = "#d8c2bd" })
vim.api.nvim_set_hl(0, "Number", { fg = "#e7bdb4" })
vim.api.nvim_set_hl(0, "Boolean", { fg = "#e7bdb4" })
vim.api.nvim_set_hl(0, "Float", { fg = "#e7bdb4" })

vim.api.nvim_set_hl(0, "Identifier", { fg = "#e9e1df" })
vim.api.nvim_set_hl(0, "Function", { fg = "#e0bfb9" })

vim.api.nvim_set_hl(0, "Statement", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Conditional", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Repeat", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Label", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Operator", { fg = "#e9e1df" })
vim.api.nvim_set_hl(0, "Keyword", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Exception", { fg = "#ffb4ab" })

vim.api.nvim_set_hl(0, "PreProc", { fg = "#e7bdb4" })
vim.api.nvim_set_hl(0, "Include", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Define", { fg = "#e7bdb4" })
vim.api.nvim_set_hl(0, "Macro", { fg = "#e7bdb4" })
vim.api.nvim_set_hl(0, "PreCondit", { fg = "#ffb4ab" })

vim.api.nvim_set_hl(0, "Type", { fg = "#d8c2bd" })
vim.api.nvim_set_hl(0, "StorageClass", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Structure", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Typedef", { fg = "#d8c2bd" })

vim.api.nvim_set_hl(0, "Special", { fg = "#e7bdb4" })
vim.api.nvim_set_hl(0, "SpecialChar", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Tag", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Delimiter", { fg = "#968f8e" })
vim.api.nvim_set_hl(0, "Debug", { fg = "#ffb4ab" })

vim.api.nvim_set_hl(0, "Underlined", { underline = true, fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "Error", { fg = "#ffb4ab", bg = "#161312" })
vim.api.nvim_set_hl(0, "ErrorMsg", { fg = "#ffb4ab", bold = true })
vim.api.nvim_set_hl(0, "WarningMsg", { fg = "#e7bdb4" })

vim.api.nvim_set_hl(0, "NonText", { fg = "#4a4645" })
vim.api.nvim_set_hl(0, "Whitespace", { fg = "#4a4645" })
vim.api.nvim_set_hl(0, "SpecialKey", { fg = "#4a4645" })

vim.api.nvim_set_hl(0, "Title", { fg = "#e0bfb9", bold = true })
vim.api.nvim_set_hl(0, "Directory", { fg = "#e0bfb9" })

vim.api.nvim_set_hl(0, "Pmenu", { fg = "#e9e1df", bg = "#221f1e" })
vim.api.nvim_set_hl(0, "PmenuSel", { fg = "#402b27", bg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "PmenuSbar", { bg = "#2d2928" })
vim.api.nvim_set_hl(0, "PmenuThumb", { bg = "#4a4645" })

vim.api.nvim_set_hl(0, "StatusLine", { fg = "#e9e1df", bg = "#2d2928" })
vim.api.nvim_set_hl(0, "StatusLineNC", { fg = "#968f8e", bg = "#221f1e" })
vim.api.nvim_set_hl(0, "TabLine", { fg = "#968f8e", bg = "#221f1e" })
vim.api.nvim_set_hl(0, "TabLineSel", { fg = "#402b27", bg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "TabLineFill", { bg = "#161312" })

vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#e9e1df", bg = "#221f1e" })
vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#4a4645" })
vim.api.nvim_set_hl(0, "VertSplit", { fg = "#4a4645" })

vim.api.nvim_set_hl(0, "Folded", { fg = "#968f8e", bg = "#221f1e" })
vim.api.nvim_set_hl(0, "FoldColumn", { fg = "#4a4645", bg = "#161312" })

vim.api.nvim_set_hl(0, "DiffAdd", { bg = "#221f1e", fg = "#4caf50" })
vim.api.nvim_set_hl(0, "DiffChange", { bg = "#221f1e", fg = "#e7bdb4" })
vim.api.nvim_set_hl(0, "DiffDelete", { bg = "#221f1e", fg = "#ffb4ab" })
vim.api.nvim_set_hl(0, "DiffText", { bg = "#58413d", fg = "#402b27" })

vim.api.nvim_set_hl(0, "SpellBad", { undercurl = true, sp = "#ffb4ab" })
vim.api.nvim_set_hl(0, "SpellCap", { undercurl = true, sp = "#e0bfb9" })
vim.api.nvim_set_hl(0, "SpellLocal", { undercurl = true, sp = "#d8c2bd" })
vim.api.nvim_set_hl(0, "SpellRare", { undercurl = true, sp = "#e7bdb4" })

vim.api.nvim_set_hl(0, "DiagnosticError", { fg = "#ffb4ab" })
vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = "#e8c766" })
vim.api.nvim_set_hl(0, "DiagnosticInfo", { fg = "#e0bfb9" })
vim.api.nvim_set_hl(0, "DiagnosticHint", { fg = "#968f8e" })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = "#ffb4ab" })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = "#e8c766" })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineInfo", { undercurl = true, sp = "#e0bfb9" })
vim.api.nvim_set_hl(0, "DiagnosticUnderlineHint", { undercurl = true, sp = "#968f8e" })

vim.api.nvim_set_hl(0, "LspReferenceText", { bg = "#2d2928" })
vim.api.nvim_set_hl(0, "LspReferenceRead", { bg = "#2d2928" })
vim.api.nvim_set_hl(0, "LspReferenceWrite", { bg = "#2d2928" })

vim.api.nvim_set_hl(0, "NvimTreeNormal", { fg = "#e9e1df", bg = "#161312" })
vim.api.nvim_set_hl(0, "NvimTreeIndentMarker", { fg = "#4a4645" })
vim.api.nvim_set_hl(0, "NvimTreeGitDirty", { fg = "#e8c766" })
vim.api.nvim_set_hl(0, "NvimTreeGitNew", { fg = "#4caf50" })
vim.api.nvim_set_hl(0, "NvimTreeGitDeleted", { fg = "#ffb4ab" })

vim.g.colors_name = "matugen"
