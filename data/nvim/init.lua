-- https://neovim.io/doc/user/lua-guide.html
vim.opt.completeopt = { "menuone", "noinsert", "noselect", "fuzzy" }
vim.opt.title = true
vim.opt.virtualedit = "block"
vim.opt.whichwrap = "<,>,[,]"

-- Case character
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Line number
vim.opt.number = true
vim.opt.scrolloff = 4
vim.opt.signcolumn = "number"

-- Tab
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Wrap
vim.opt.breakindent = true
vim.opt.linebreak = true

-- Clipboard support
vim.opt.clipboard = "unnamedplus"

-- Mouse support
vim.opt.mouse = "a"
vim.opt.mousemodel = "popup"
vim.opt.mousescroll = "ver:4,hor:6"

-- https://neovim.io/doc/user/diagnostic.html#diagnostic-api
vim.diagnostic.config({
	underline = false,
})

-- Typo
vim.cmd("command W w")
vim.cmd("command Q q")
vim.cmd("command WQ wq")
vim.cmd("command Wq wq")
vim.cmd("command QA qa")
vim.cmd("command Qa qa")

-- Leader
vim.g.mapleader = ";"
vim.keymap.set("n", "'", "<Leader>", { remap = true })

-- Keymap
vim.keymap.set("n", "n", "nzz")
vim.keymap.set("n", "N", "Nzz")
vim.keymap.set("n", "{", "{zz")
vim.keymap.set("n", "}", "}zz")

-- Up/Down visual line instead of physical line
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set("n", "<Down>", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "<Up>", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Unnamed register aka black hole to not push to register aka trigger yank
vim.keymap.set({ "n", "v" }, "<Leader>d", '"_d')
vim.keymap.set({ "n", "v" }, "<Leader>c", '"_c')
vim.keymap.set({ "n", "v" }, "<Leader>x", '"_x')

-- Conflict with :q
-- https://neovim.io/doc/user/cmdline.html#c_CTRL-F
vim.keymap.set({ "n", "v" }, "q:", "<Nop>")

-- Conflict with QMK Space Cadet
vim.keymap.set({ "n", "v" }, "(", "<Nop>")
vim.keymap.set({ "n", "v" }, ")", "<Nop>")

-- Disable scrolling
-- https://neovim.io/doc/user/scroll.html
vim.keymap.set({ "n", "v" }, "<C-e>", "<Nop>")
vim.keymap.set({ "n", "v" }, "<C-d>", "<Nop>")
vim.keymap.set({ "n", "v" }, "<C-f>", "<Nop>")
vim.keymap.set({ "n", "v" }, "<C-y>", "<Nop>")
vim.keymap.set({ "n", "v" }, "<C-u>", "<Nop>")
vim.keymap.set({ "n", "v" }, "<C-b>", "<Nop>")
vim.keymap.set({ "n", "v" }, "H", "<Nop>")
vim.keymap.set({ "n", "v" }, "M", "<Nop>")
vim.keymap.set({ "n", "v" }, "L", "<Nop>")

-- Disable annoying keymap
vim.keymap.set({ "n", "v" }, "<F1>", "<Nop>")

-- Disable more
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.no_plugin_maps = 1

-- Disable comment on new line
vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function()
		vim.opt_local.formatoptions:remove({ "c", "r", "o" })
	end,
})

-- Reset jump list
vim.api.nvim_create_autocmd("VimEnter", {
	pattern = "*",
	callback = function()
		vim.cmd("clearjumps")
	end,
})

-- https://neovim.io/doc/user/plugins/#standard-plugin-list
vim.cmd.packadd("nohlsearch")

-- https://neovim.io/doc/user/pack/#vim.pack
vim.pack.add({
	-- Colorschemes
	{
		src = "https://github.com/catppuccin/nvim",
		name = "catppuccin",
		version = "edefef779ab08ce1a4a404713e3012b0d202bd35",
	},

	{ src = "https://github.com/Saghen/blink.cmp", version = vim.version.range("1.*") },

	{ src = "https://github.com/lewis6991/gitsigns.nvim", version = "c932f605baf74156ecfd2f6de4e498cdb815e310" },

	{ src = "https://github.com/tpope/vim-projectionist", version = "5ff7bf79a6ef741036d2038a226bcb5f8b1cd296" },

	{ src = "https://github.com/ibhagwan/fzf-lua", version = "ab9617d6f61075aec53d648416d61aa9c0b1f8cf" },

	{ src = "https://github.com/nvim-mini/mini.nvim", version = "040748f045a874174257a79a5cb3ac3e4d74e3bf" },

	-- Programming languages
	{ src = "https://github.com/aklt/plantuml-syntax", version = "c14231d4f86645d9e8b291eae18bee5a7bc4a0fa" },

	{ src = "https://github.com/stevearc/conform.nvim", version = "a4938f667f36de219b97becb363c6d2296150ef2" },

	{ src = "https://github.com/neovim/nvim-lspconfig", version = vim.version.range("2.*") },

	{ src = "https://github.com/zbirenbaum/copilot.lua", version = vim.version.range("3.*") },
}, {
	confirm = false,
})

require("catppuccin").setup({
	flavour = "mocha",
	transparent_background = true,
	float = {
		transparent = true,
		solid = true,
	},
	custom_highlights = function(colors)
		return {
			-- Help my eyes
			Comment = {
				fg = colors.overlay2,
			},
			LineNr = {
				fg = colors.overlay1,
			},
			markdownLinkText = {
				style = {},
			},
			EndOfBuffer = {
				link = "NonText",
			},
			-- Support mini.statusline
			MiniStatuslineFilename = {
				link = "StatusLine",
			},
			MiniStatuslineInactive = {
				link = "StatusLine",
			},
		}
	end,
})

vim.cmd("colorscheme catppuccin-nvim")

require("blink.cmp").setup({
	keymap = {
		preset = "none",
		["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
		["<CR>"] = { "accept", "fallback" },
		["<Up>"] = { "select_prev", "fallback" },
		["<Down>"] = { "select_next", "fallback" },
	},
	completion = {
		list = {
			selection = {
				preselect = false,
			},
		},
		menu = {
			auto_show = false,
		},
		documentation = {
			auto_show = true,
		},
	},
	sources = {
		default = { "lsp", "path", "buffer" },
	},
})

local gitsigns = require("gitsigns")
gitsigns.setup({
	current_line_blame = true,
	current_line_blame_opts = {
		ignore_whitespace = true,
	},
	on_attach = function(bufnr)
		vim.keymap.set("n", "]h", function()
			gitsigns.nav_hunk("next", {
				target = "all",
			})
		end, { buf = bufnr })

		vim.keymap.set("n", "[h", function()
			gitsigns.nav_hunk("prev", {
				target = "all",
			})
		end, { buf = bufnr })

		-- My Sofle V2 do not have map `[`, `]` directly
		vim.keymap.set("n", ")h", "]h", {
			remap = true,
			buf = bufnr,
		})
		vim.keymap.set("n", "(h", "[h", {
			remap = true,
			buf = bufnr,
		})
	end,
})

vim.g.projectionist_heuristics = {
	["*.go"] = {
		["*.go"] = {
			alternate = "{}_test.go",
			type = "source",
		},
		["*_generated.go"] = {
			alternate = "{}_test.go",
			type = "source",
		},
		["*_gen.go"] = {
			alternate = "{}_test.go",
			type = "source",
		},
		["*_test.go"] = {
			alternate = { "{}.go", "{}_generated.go", "{}_gen.go" },
			type = "test",
		},
	},
}
vim.keymap.set("n", "<Leader>a", ":A<CR>")

local fzf_lua = require("fzf-lua")
fzf_lua.setup({
	file_icons = "mini",
})

vim.keymap.set("n", "<leader>b", fzf_lua.buffers)
vim.keymap.set("n", "<leader>f", function()
	fzf_lua.files({
		hidden = true,
	})
end)
vim.keymap.set("n", "<leader>l", fzf_lua.blines)
vim.keymap.set("n", "<leader>rg", fzf_lua.live_grep)
vim.keymap.set("n", "<leader>rs", fzf_lua.resume)
vim.keymap.set("n", "<leader>gs", fzf_lua.git_status)
vim.keymap.set("n", "<Space>s", fzf_lua.lsp_document_symbols)
vim.keymap.set("n", "gr", fzf_lua.lsp_references, { nowait = true })
vim.keymap.set("n", "<Space>i", fzf_lua.lsp_implementations)

require("mini.ai").setup()

require("mini.pairs").setup()

require("mini.surround").setup()

require("mini.bracketed").setup({
	comment = { suffix = "" },
	diagnostic = { suffix = "" },
	file = { suffix = "" },
	indent = { suffix = "" },
	jump = { suffix = "" },
	location = { suffix = "" },
	oldfile = { suffix = "" },
	quickfix = { suffix = "" },
	undo = { suffix = "" },
	window = { suffix = "" },
	yank = { suffix = "" },
})

-- My Sofle V2 do not have map `[`, `]` directly
-- buffer
vim.keymap.set("n", ")b", "]b", { remap = true })
vim.keymap.set("n", "(b", "[b", { remap = true })
vim.keymap.set("n", ")B", "]B", { remap = true })
vim.keymap.set("n", "(B", "[B", { remap = true })

-- conflict
vim.keymap.set("n", ")x", "]x", { remap = true })
vim.keymap.set("n", "(x", "[x", { remap = true })
vim.keymap.set("n", ")X", "]X", { remap = true })
vim.keymap.set("n", "(X", "[X", { remap = true })

-- diagnostic
vim.keymap.set("n", ")d", "]d", { remap = true })
vim.keymap.set("n", "(d", "[d", { remap = true })
vim.keymap.set("n", ")D", "]D", { remap = true })
vim.keymap.set("n", "(D", "[D", { remap = true })

require("mini.files").setup({
	content = {
		filter = function(fs_entry)
			local ignoreds = {
				[".git"] = true,
				[".DS_Store"] = true,
				[".venv"] = true,
				[".ruff_cache"] = true,
				["__pycache__"] = true,
			}

			return not ignoreds[fs_entry.name]
		end,
	},
	mappings = {
		go_in = "",
		go_in_plus = "<CR>",
		go_out = "",
		go_out_plus = "<BS>",
		reset = "",
	},
})

vim.keymap.set("n", "<C-n>", function()
	MiniFiles.open(nil, false)
end)

vim.keymap.set("n", "<Leader>n", function()
	MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
end)

local hipatterns = require("mini.hipatterns")
hipatterns.setup({
	highlighters = {
		todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
		hex_color = hipatterns.gen_highlighter.hex_color(),
	},
})

require("mini.git").setup()

-- Appearance
require("mini.cursorword").setup()

require("mini.icons").setup()

require("mini.indentscope").setup()

require("mini.notify").setup()

require("mini.statusline").setup()

-- Use cl instead of s
vim.keymap.set({ "n", "x" }, "s", "<Nop>")

local conform = require("conform")
conform.setup({
	formatters_by_ft = {
		["_"] = { "trim_whitespace" },
		bash = { "shfmt" },
		go = { "goimports", "gofumpt" },
		just = { "just" },
		lua = { "stylua" },
		proto = { "buf" },
		r = { "air" },
		sh = { "shfmt" },
		toml = { "trim_whitespace", "taplo" },
		typst = { "typstyle" },
		yaml = { "prettier" },
		zsh = { "shfmt" },
	},
	log_level = vim.log.levels.OFF,
	formatters = {
		-- https://github.com/stevearc/conform.nvim/blob/master/lua/conform/formatters/gofumpt.lua
		gofumpt = {
			prepend_args = {
				"-extra",
			},
		},
		-- https://github.com/stevearc/conform.nvim/blob/master/lua/conform/formatters/shfmt.lua
		shfmt = {
			prepend_args = {
				"-s",
				"-i",
				"4",
			},
		},
		-- https://github.com/stevearc/conform.nvim/blob/master/lua/conform/formatters/taplo.lua
		taplo = {
			args = {
				"fmt",
				"-o",
				"indent_string=    ",
				"-o",
				"allowed_blank_lines=1",
				"-",
			},
		},
	},
})

vim.keymap.set({ "n", "v" }, "<Space>f", function()
	conform.format({ async = true })
end)

-- Go
-- https://github.com/golang/tools/blob/master/gopls/doc/vim.md
-- https://github.com/golang/tools/blob/master/gopls/doc/settings.md
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md#gopls
vim.lsp.config("gopls", {
	settings = {
		gopls = {
			hints = {
				constantValues = true,
				parameterNames = true,
			},
		},
	},
})
vim.lsp.enable("gopls")

-- Protobuf
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md#buf_ls
vim.lsp.enable("buf_ls")

-- Python
-- https://docs.astral.sh/ruff/editors/setup/#neovim
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md#ruff
vim.lsp.enable("ruff")

-- https://docs.astral.sh/ty/editors/#neovim
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md#ty
vim.lsp.enable("ty")

-- Lua
-- https://luals.github.io/#neovim-install
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md#lua_ls
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			workspace = {
				library = {
					vim.env.VIMRUNTIME,
				},
			},
		},
	},
})
vim.lsp.enable("lua_ls")

-- R
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md#r_language_server
vim.lsp.enable("r_language_server")

-- Typst
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md#tinymist
vim.lsp.enable("tinymist")

-- General
vim.keymap.set("n", "<Space>e", vim.diagnostic.open_float)
vim.keymap.set("n", "<leader>dt", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end)

vim.keymap.set("n", "<Space>ca", vim.lsp.buf.code_action)
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "<Space>k", vim.lsp.buf.hover)
vim.keymap.set("n", "gk", vim.lsp.buf.hover)
vim.keymap.set("n", "<F2>", vim.lsp.buf.rename)

vim.lsp.inlay_hint.enable(true)
vim.lsp.log.set_level("OFF")

require("copilot").setup({
	panel = {
		enabled = false,
	},
	suggestion = {
		auto_trigger = true,
		keymap = {
			accept = "<M-Right>",
			accept_word = false,
			accept_line = false,
			next = false,
			prev = false,
			dismiss = false,
			toggle_auto_trigger = false,
		},
	},
	filetypes = {
		["*"] = false,
		bash = true,
		gitcommit = true,
		go = true,
		javascript = true,
		json = true,
		just = true,
		lua = true,
		make = true,
		markdown = true,
		plantuml = true,
		proto = true,
		python = true,
		r = true,
		sh = true,
		sql = true,
		toml = true,
		typst = true,
		yaml = true,
		zsh = true,
	},
	server_opts_overrides = {
		settings = {
			telemetry = {
				telemetryLevel = "off",
			},
		},
	},
})

vim.api.nvim_create_autocmd("User", {
	pattern = "BlinkCmpMenuOpen",
	callback = function()
		vim.b.copilot_suggestion_hidden = true
	end,
})

vim.api.nvim_create_autocmd("User", {
	pattern = "BlinkCmpMenuClose",
	callback = function()
		vim.b.copilot_suggestion_hidden = false
	end,
})

vim.keymap.set("i", "<M-l>", "<M-Right>", { remap = true })
