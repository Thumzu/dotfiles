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
				-- Code blocks: catppuccin's markview integration paints them with
				-- mantle (#181825), darker than base, which reads as a black slab on
				-- the transparent window. A grey lift gets lost against the blurred
				-- grey-blue backdrop too, so tint them with a hue instead: a little
				-- of code_tint mixed into base. Raise code_tint_amount to make the
				-- blocks stand out more; swap code_tint for lavender/mauve/teal etc.
				-- MarkviewCodeFg colors the block's edge glyphs, so it must match bg.
				-- MarkviewIcon* sit on the code block's language label.
				local blend = require("catppuccin.utils.colors").blend
				local code_tint, code_tint_amount = colors.blue, 0.14
				local code_bg = blend(code_tint, colors.base, code_tint_amount)
				local rainbow = { colors.overlay2, colors.red, colors.peach, colors.yellow,
					colors.green, colors.sapphire, colors.lavender, colors.mauve }
				local hl = {
					MarkviewCode = { bg = code_bg },
					MarkviewCodeFg = { fg = code_bg },
					MarkviewCodeInfo = { fg = colors.overlay2, bg = code_bg },
				}
				for i = 0, 7 do
					hl["MarkviewIcon" .. i] = { fg = rainbow[i + 1], bg = code_bg }
				end

				return vim.tbl_extend("force", hl, {
					-- catppuccin leaves TabLine on crust (#11111b) even in transparent
					-- mode, which puts an opaque strip behind bufferline. fg is restated
					-- because custom_highlights replaces a group rather than merging it.
					-- TabLineSel/TabLineFill are already transparent - don't touch them,
					-- or bufferline's underline indicator loses its color.
					TabLine = { fg = colors.overlay0, bg = "NONE" },
				})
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
