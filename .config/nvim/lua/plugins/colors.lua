return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = false,
		priority = 1000,
		opts = {
			flavour = "mocha",
			-- Load-bearing: ghostty runs background-opacity 0.80 + background-blur 35,
			-- so nvim must not paint its own background or the blur is covered up.
			transparent_background = true,
			float = { transparent = true },
			custom_highlights = function(colors)
				return {
					-- catppuccin leaves TabLine on crust (#11111b) even in transparent
					-- mode, which puts an opaque strip behind bufferline. fg is restated
					-- because custom_highlights replaces a group rather than merging it.
					-- TabLineSel/TabLineFill are already transparent - don't touch them,
					-- or bufferline's underline indicator loses its color.
					TabLine = { fg = colors.overlay0, bg = "NONE" },
				}
			end,
		},
		config = function(_, opts)
			require("catppuccin").setup(opts)
			vim.cmd.colorscheme("catppuccin-mocha")
		end,
	},

	-- Alternatives, kept for switching back:
	--   vim.cmd.colorscheme("custom")          -- ~/.config/nvim/colors/custom.vim
	--   vim.cmd.colorscheme("gruber-darker")
	--   vim.cmd.colorscheme("ghostty-default-style-dark")
	{ "tjdevries/colorbuddy.nvim" },
	{ "blazkowolf/gruber-darker.nvim" },
	{
		"nkxxll/ghostty-default-style-dark.nvim",
		opts = {
			on_highlights = function(hl, _)
				hl.StatusLine.bg = "NONE"
				hl.StatusLineNC.bg = "NONE"
			end,
		},
	},
}
