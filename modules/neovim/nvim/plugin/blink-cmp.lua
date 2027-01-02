-- Completion. v2 has no release yet, so this tracks the default branch and
-- builds the fuzzy matcher from source, which needs cargo (from nvim's wrapper)
-- and a linker (Xcode CLT).
vim.pack.add({
	"https://github.com/saghen/blink.lib",
	"https://github.com/saghen/blink.cmp",
})

local cmp = require("blink.cmp")

-- Does nothing if the library for the current commit is already built.
cmp.build():pwait()

cmp.setup({
	keymap = {
		preset = "default",
		["<Esc>"] = {
			function()
				vim.snippet.stop()
			end,
			"fallback",
		},
	},
	completion = {
		accept = {
			dot_repeat = false,
			auto_brackets = { enabled = false },
		},
		list = { selection = { auto_insert = false } },
		menu = {
			draw = {
				components = {
					label = {
						text = function(ctx)
							return ctx.label
						end,
					},
				},
			},
		},
	},
	sources = { default = { "lsp", "snippets" } },
})
