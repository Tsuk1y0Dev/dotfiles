return {
  dir = vim.fn.stdpath("config"),
  lazy = false,
  priority = 1000,
  config = function()
    local hl = function(group, opts)
      vim.api.nvim_set_hl(0, group, opts)
    end

    vim.o.background = "dark"

    -- UI and Windows
    hl("Normal",       { fg = "#EAEAEA", bg = "NONE" }) -- Main text
    hl("NormalFloat",  { fg = "#EAEAEA", bg = "NONE" }) -- Floating windows
    hl("ColorColumn",  { fg = "NONE",    bg = "#333333" }) -- 80-column line boundary
    hl("CursorLine",   { fg = "NONE",    bg = "#262626" }) -- Current line background
    hl("LineNr",       { fg = "#666666", bg = "NONE" }) -- Line numbers
    hl("CursorLineNr", { fg = "#FFFFFF", bg = "NONE", bold = true }) -- Active line number
    hl("Visual",       { fg = "#000000", bg = "#FFFFFF" }) -- Visual selection (Inverted)
    hl("WinSeparator", { fg = "#444444", bg = "NONE" }) -- Window borders

    -- Text Syntax
    hl("Comment",      { fg = "#5A5A5A", italic = true }) -- Comments
    hl("Statement",    { fg = "#FFFFFF", bold = true })   -- Keywords (if, return)
    hl("Type",         { fg = "#C5C5C5", italic = true }) -- Data types
    hl("Function",     { fg = "#EAEAEA", bold = false })  -- Functions
    hl("Identifier",   { fg = "#A8A8A8" })                -- Variables

    -- Signs, Operators and Brackets
    hl("Operator",     { fg = "#7A7A7A" }) -- Operators (=, +, ==)
    hl("Special",      { fg = "#999999" })
    hl("PreProc",      { fg = "#888888" }) -- Preprocessor (#include, import)
    hl("@punctuation.bracket", { fg = "#666666" }) -- Brackets () [] {}
    hl("MatchParen",   { fg = "#000000", bg = "#EAEAEA", bold = true }) -- Matching bracket pair

    -- Literals and Data
    hl("String",       { fg = "#8A8A8A", italic = true }) -- Strings
    hl("Character",    { fg = "#8A8A8A" })
    hl("Number",       { fg = "#FFFFFF" })   -- Numbers
    hl("Boolean",      { fg = "#FFFFFF" })
    hl("Todo",         { fg = "#000000", bg = "#FFFFFF", bold = true })

    -- Search and Yank Animation
    hl("IncSearch",    { fg = "#000000", bg = "#FFFFFF" }) -- Yank highlight (Matches visual style)

    -- File Tree Integration (Neo-tree)
    hl("NeoTreeNormal",       { fg = "#EAEAEA", bg = "NONE" })
    hl("NeoTreeNormalNC",     { fg = "#EAEAEA", bg = "NONE" })
    hl("NeoTreeWinSeparator", { fg = "#444444", bg = "NONE" })

    -- Icons Styling
    pcall(function()
      for _, icon in pairs(require("nvim-web-devicons").get_icons()) do
        hl("DevIcon" .. icon.name, { fg = "#A0A0A0", bg = "NONE" })
      end
    end)
  end,
}
