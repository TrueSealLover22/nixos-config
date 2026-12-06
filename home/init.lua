-- init.lua — loaded by the NixOS module (see neovim.nix).
-- Plugins are installed by Nix, so this file only configures them.

------------------------------------------------------------
-- Options
------------------------------------------------------------
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.ignorecase = true
opt.smartcase = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 8
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 400
opt.splitright = true
opt.splitbelow = true
opt.completeopt = { "menu", "menuone", "noselect" }

-- Nix convention: 2 spaces
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true

------------------------------------------------------------
-- Plugin setup (safe: a missing plugin won't break startup)
------------------------------------------------------------

local function apply()
	package.loaded["matugen-colors"] = nil
	local ok, colors = pcall(require, "matugen-colors")
	if ok then
		require("base16-colorscheme").setup(colors)
	end
end

apply()
vim.api.nvim_create_autocmd("Signal", { pattern = "SIGUSR1", callback = apply })

local function setup(name, opts)
	local ok, mod = pcall(require, name)
	if ok then
		mod.setup(opts or {})
	end
end

setup("nvim-tree")
setup("gitsigns")
setup("nvim-autopairs")
setup("Comment")
setup("nvim-surround")
setup("which-key")

setup("conform", {
	formatters_by_ft = {
		nix = { "nixfmt" },
		lua = { "stylua" },
		java = { "google-java-format" },
		python = { "ruff_format" },
	},
	format_on_save = { timeout_ms = 1500, lsp_fallback = true },
})

-- Treesitter highlighting via Neovim's built-in API (grammars come from Nix)
vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

------------------------------------------------------------
-- Completion (nvim-cmp)
------------------------------------------------------------
local cmp = require("cmp")
local luasnip = require("luasnip")

cmp.setup({
	snippet = {
		expand = function(args)
			luasnip.lsp_expand(args.body)
		end,
	},
	mapping = cmp.mapping.preset.insert({
		["<C-Space>"] = cmp.mapping.complete(),
		["<CR>"] = cmp.mapping.confirm({ select = false }),
		["<Tab>"] = cmp.mapping(function(fallback)
			if cmp.visible() then
				cmp.select_next_item()
			elseif luasnip.expand_or_jumpable() then
				luasnip.expand_or_jump()
			else
				fallback()
			end
		end, { "i", "s" }),
		["<S-Tab>"] = cmp.mapping(function(fallback)
			if cmp.visible() then
				cmp.select_prev_item()
			elseif luasnip.jumpable(-1) then
				luasnip.jump(-1)
			else
				fallback()
			end
		end, { "i", "s" }),
	}),
	sources = cmp.config.sources(
		{ { name = "nvim_lsp" }, { name = "luasnip" } },
		{ { name = "path" }, { name = "buffer" } }
	),
})

------------------------------------------------------------
-- LSP (Neovim 0.11+ API). Binaries come from extraPackages.
------------------------------------------------------------
local capabilities = require("cmp_nvim_lsp").default_capabilities()
local flake = "/etc/nixos/nixos-config"
local host = "LOQ15Nix"

vim.lsp.config("nixd", {
	cmd = { "nixd" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", ".git" },
	capabilities = capabilities,
	settings = {
		nixd = {
			nixpkgs = {
				expr = string.format('import (builtins.getFlake "%s").inputs.nixpkgs { }', flake),
			},
			formatting = { command = { "nixfmt" } },
			options = {
				-- NixOS option completion from your own flake
				nixos = {
					expr = string.format('(builtins.getFlake "%s").nixosConfigurations.%s.options', flake, host),
				},
				-- Home Manager option completion (works when HM is a NixOS module)
				["home-manager"] = {
					expr = string.format(
						'(builtins.getFlake "%s").nixosConfigurations.%s.options.home-manager.users.type.getSubOptions []',
						flake,
						host
					),
				},
			},
		},
	},
})
vim.lsp.enable("nixd")

vim.lsp.config("lua_ls", {
	cmd = { "lua-language-server" },
	filetypes = { "lua" },
	root_markers = { ".luarc.json", ".git" },
	capabilities = capabilities,
	settings = { Lua = { diagnostics = { globals = { "vim" } } } },
})
vim.lsp.enable("lua_ls")

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local function bufMap(keys, fn, desc)
			vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = desc })
		end
		bufMap("gd", vim.lsp.buf.definition, "Go to definition")
		bufMap("gr", vim.lsp.buf.references, "References")
		bufMap("K", vim.lsp.buf.hover, "Hover")
		bufMap("<leader>rn", vim.lsp.buf.rename, "Rename")
		bufMap("<leader>ca", vim.lsp.buf.code_action, "Code action")
	end,
})

vim.diagnostic.config({ virtual_text = true, severity_sort = true })

------------------------------------------------------------
-- Keymaps
------------------------------------------------------------
local map = vim.keymap.set
map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("v", "<", "<gv")
map("v", ">", ">gv")
map("n", "[d", function()
	vim.diagnostic.jump({ count = -1 })
end, { desc = "Prev diagnostic" })
map("n", "]d", function()
	vim.diagnostic.jump({ count = 1 })
end, { desc = "Next diagnostic" })

map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "File tree" })
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Help" })

-- NixOS shortcuts (rebuild runs in a terminal split so you can see the output)
local function rebuild(action)
	vim.cmd("botright split | terminal sudo nixos-rebuild " .. action .. " --flake " .. flake .. "#" .. host)
end
map("n", "<leader>nc", function()
	vim.cmd.cd(flake)
	require("telescope.builtin").find_files()
end, { desc = "Open NixOS config" })
map("n", "<leader>nr", function()
	rebuild("switch")
end, { desc = "nixos-rebuild switch" })
map("n", "<leader>nt", function()
	rebuild("test")
end, { desc = "nixos-rebuild test" })
map("n", "<leader>nb", function()
	rebuild("build")
end, { desc = "nixos-rebuild build" })
map("n", "<leader>nk", "<cmd>!nix flake check " .. flake .. "<cr>", { desc = "nix flake check" })

------------------------------------------------------------
-- Autocmds
------------------------------------------------------------
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank({ timeout = 150 })
	end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
	callback = function(args)
		local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
		if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})
