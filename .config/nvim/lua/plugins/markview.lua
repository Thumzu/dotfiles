-- Markdown rendering
--
-- markview runs on its defaults: the look comes from the setup around it.
--   * colors.lua: catppuccin mocha, transparent_background = true.
--     catppuccin's auto_integrations spots markview and sets every
--     Markview* highlight (headings, code blocks, quotes, tables).
--   * treesitter.lua: markdown + markdown_inline parsers (html, yaml too).
--   * ghostty: theme Catppuccin Mocha, Iosevka NF, opacity 0.80, blur 35.
--     A Nerd Font is needed for the heading and list icons.
return {
    "OXY2DEV/markview.nvim",
    lazy = false,

    -- Completion for `blink.cmp`
    -- dependencies = { "saghen/blink.cmp" },
};
