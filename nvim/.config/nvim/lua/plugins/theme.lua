return {
  dir = vim.fn.stdpath("config"),
  lazy = false,
  priority = 1000,
  config = function()
    local hl = function(group, opts)
      vim.api.nvim_set_hl(0, group, opts)
    end

    vim.o.background = "dark"

    -- Palette extracted from your Hyprland, Fuzzel & Desktop UI
    local c = {
      bg_dark    = "#0b0e14", -- Deep space shadow
      bg_surface = "#10141e", -- Fuzzel / widget card navy
      bg_subtle  = "#182030", -- CursorLine / subtle highlight
      border     = "#263348", -- Inactive separator
      cyan_dim   = "#3e6d7c", -- Fuzzel muted text / comments
      slate      = "#93a1a1", -- Fuzzel counter / secondary text
      fg_soft    = "#cbd5e1", -- Soft ice-white for identifiers
      fg         = "#eaeaea", -- Crisp main text
      white      = "#ffffff", -- Pure white keywords & active numbers
      cyan       = "#8ae2ff", -- Fuzzel match / primary accent
      cyan_glow  = "#a6faff", -- Hyprland active border / bright accent
    }

    -- UI and Windows
    hl("Normal",       { fg = c.fg, bg = "NONE" })
    hl("NormalFloat",  { fg = c.fg, bg = c.bg_surface })
    hl("FloatBorder",  { fg = c.cyan, bg = c.bg_surface })
    hl("ColorColumn",  { fg = "NONE", bg = c.bg_surface })
    hl("CursorLine",   { fg = "NONE", bg = c.bg_subtle })
    hl("LineNr",       { fg = c.cyan_dim, bg = "NONE" })
    hl("CursorLineNr", { fg = c.cyan_glow, bg = "NONE", bold = true })
    hl("Visual",       { fg = c.bg_surface, bg = c.cyan })
    hl("WinSeparator", { fg = c.border, bg = "NONE" })
    hl("Pmenu",        { fg = c.slate, bg = c.bg_surface })
    hl("PmenuSel",     { fg = c.bg_surface, bg = c.cyan, bold = true })

    -- Text Syntax (Minimalist Ice & Slate Hierarchy)
    hl("Comment",      { fg = c.cyan_dim, italic = true })
    hl("Statement",    { fg = c.cyan_glow, bold = true })
    hl("Keyword",      { fg = c.cyan_glow, bold = true })
    hl("Type",         { fg = c.cyan, italic = true })
    hl("Function",     { fg = c.white, bold = false })
    hl("Identifier",   { fg = c.fg_soft })

    -- Signs, Operators and Brackets
    hl("Operator",     { fg = c.slate })
    hl("Special",      { fg = c.cyan })
    hl("PreProc",      { fg = c.cyan_dim })
    hl("@punctuation.bracket", { fg = c.cyan_dim })
    hl("MatchParen",   { fg = c.bg_surface, bg = c.cyan_glow, bold = true })

    -- Literals and Data
    hl("String",       { fg = c.slate, italic = true })
    hl("Character",    { fg = c.slate })
    hl("Number",       { fg = c.cyan })
    hl("Boolean",      { fg = c.cyan_glow, bold = true })
    hl("Todo",         { fg = c.bg_surface, bg = c.cyan_glow, bold = true })

    -- Search and Yank Animation
    hl("Search",       { fg = c.bg_surface, bg = c.cyan_dim })
    hl("IncSearch",    { fg = c.bg_surface, bg = c.cyan_glow, bold = true })

    -- File Tree Integration (Neo-tree)
    hl("NeoTreeNormal",       { fg = c.fg, bg = "NONE" })
    hl("NeoTreeNormalNC",     { fg = c.fg, bg = "NONE" })
    hl("NeoTreeWinSeparator", { fg = c.border, bg = "NONE" })
    hl("NeoTreeDirectoryIcon",{ fg = c.cyan })
    hl("NeoTreeDirectoryName",{ fg = c.fg_soft })

    -- Icons Styling
    pcall(function()
      for _, icon in pairs(require("nvim-web-devicons").get_icons()) do
        hl("DevIcon" .. icon.name, { fg = c.cyan_dim, bg = "NONE" })
      end
    end)
  end,
}

