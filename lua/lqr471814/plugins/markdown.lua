local keymap = require("lqr471814.lib.keymap")
local mathzone = require("lqr471814.lib.mathzone")
local wrap = require("lqr471814.lib.wrap")

---@param line string
local function line_startswith_bullet(line)
	return string.match(line, "^%s*-") ~= nil
		or string.match(line, "^%s*%*") ~= nil
		or string.match(line, "^%s*%+") ~= nil
		or string.match(line, "^%s*%d+%.") ~= nil
		or string.match(line, "^%s*%d+%)") ~= nil
end

local function bullets_mapping(buf)
	local function map(mode, lhs, rhs, options)
		keymap.overwrite_buffer_map(mode, lhs, rhs, options, buf)
	end

	map("n", "<leader>rl", "<Plug>(bullets-renumber)", { desc = "Renumber bullets." })
	map("i", "<cr>", function()
		if require("blink.cmp").accept() then
			return ""
		end
		return "<Plug>(bullets-newline-cr)"
	end, { desc = "Accept completion or insert bullet.", expr = true })

	map("n", "o", function()
		vim.cmd("InsertNewBulletO")
	end)
	map("n", "2o", function()
		vim.cmd("InsertNewBulletO")
		vim.cmd("InsertNewBulletO")
	end)
	map("n", "<leader>d", "<Plug>(bullets-toggle-checkbox)", { desc = "Toggle checkbox." })

	map("i", "<Tab>", function()
		if mathzone.in_mathzone() then
			return "<Cmd>lua require('luasnip').jump(1)<CR>"
		end
		if line_startswith_bullet(vim.api.nvim_get_current_line()) then
			return "<C-o><Plug>(bullets-demote)"
		end
		return "<Plug>(Tabout)"
	end, { desc = "Jump snippet or de-indent bullet.", expr = true })
	map("i", "<S-Tab>", function()
		if mathzone.in_mathzone() then
			return "<Cmd>lua require('luasnip').jump(-1)<CR>"
		end
		if line_startswith_bullet(vim.api.nvim_get_current_line()) then
			return "<C-o><Plug>(bullets-promote)"
		end
		return "<Plug>(TaboutBack)"
	end, { desc = "Jump snippet backward or indent bullet.", expr = true })
end

local plugins = {
	-- this plugin already does lazy-loading by default, lazy-loading tends to
	-- interfere with its functioning
	{
		"Kicamon/markdown-table-mode.nvim",
		config = function()
			require("markdown-table-mode").setup()

			local enabled = false

			--- @type "off" | "hard" | "soft"
			local wrapStatus

			keymap.overwrite_map("n", "<leader>tm", function()
				enabled = not enabled
				if enabled then
					vim.cmd("Mtm")
					vim.cmd("RenderMarkdown disable")
					wrapStatus = wrap.status()
					wrap.set("off")
				else
					vim.cmd("Mtm")
					vim.cmd("RenderMarkdown enable")
					wrap.set(wrapStatus)
				end
			end)
		end,
	},
	{
		"kaymmm/bullets.nvim",
		dependencies = {
			"saghen/blink.cmp",
		},
		commit = "cfc5c6038d6edcb93509ea7d96d9c8fe3dad5438",
		ft = "markdown",
		config = function()
			require("Bullets").setup({
				outline_levels = { "num", "std-" },
				mappings = false,
			})
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("MarkdownBulletsMappings", { clear = true }),
				pattern = "markdown",
				callback = function(ev)
					bullets_mapping(ev.buf)
				end,
			})
		end,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = {
			"echasnovski/mini.icons",
			"nvim-tree/nvim-web-devicons",
		},
		ft = "markdown",
		config = function()
			require("render-markdown").setup(
				---@module 'render-markdown'
				---@type render.md.UserConfig
				{
					completions = {
						blink = {
							enabled = true,
						},
					},
					render_modes = true,

					win_options = {
						conceallevel = { default = vim.o.conceallevel, rendered = 3 },
						concealcursor = { default = vim.o.concealcursor, rendered = "" },
					},
					anti_conceal = {
						enabled = true,
						ignore = {
							quote = true,
							code_background = true,
							indent = true,
							sign = true,
							virtual_lines = true,
						},
					},

					heading = {
						enabled = true,
						sign = false,
					},
					latex = {
						enabled = false,
					},
					html = {
						enabled = false,
					},
					yaml = {
						enabled = false,
					},
				}
			)
		end,
	},
	-- lazy loading already done, no need to add
	{
		"jannis-baum/vivify.vim",
		config = function()
			vim.g.vivify_instant_refresh = 0
		end,
	},
	{
		"ApexGP/mdmath.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
		},
		opts = {
			hide_on_insert = false,
		},
	},
}

return { plugins = plugins }
