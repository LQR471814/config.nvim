return {
	"folke/snacks.nvim",
	priority = 1000,
	config = function()
		local excluded_files_for_search = {
			".git",
			".venv",
			".markdowndb",
			"node_modules",
			".treesitter",
			"*.fls",
			"*.aux",
			"*.fdb_latexmk",
			"*.synctex.gz",
			"*.pdf_tex",
			"*.dvi",
			"*.ps",
			"*.bbl",
			"*.bcf",
			"*.blg",
			"*.out",
			"*.run.xml",
			"*.xdv",
			"*.vimtex",
			"*.db",
			"*_md_ltex.json",
		}

		-- Make the grep picker use `rga` (ripgrep-all) instead of `rg`.
		-- The grep source hardcodes `rg`, so wrap its finder and swap the
		-- spawned command. `rga` is a drop-in wrapper that accepts the same
		-- flags and output format.
		local grep_source = require("snacks.picker.source.grep")
		local proc_source = require("snacks.picker.source.proc")
		local orig_grep = grep_source.grep
		grep_source.grep = function(opts, ctx)
			local orig_proc = proc_source.proc
			proc_source.proc = function(proc_opts, proc_ctx)
				if proc_opts.cmd == "rg" then
					proc_opts.cmd = "rga"
				end
				return orig_proc(proc_opts, proc_ctx)
			end
			local ok, result = pcall(orig_grep, opts, ctx)
			proc_source.proc = orig_proc
			if not ok then
				error(result)
			end
			return result
		end

		require("snacks").setup(
			---@type snacks.Config
			{
				notifier = {},
				image = {
					doc = {
						inline = false,
						float = true,
						max_width = 66,
						max_height = 16,
					},
					math = { enabled = false },
				},
				lazygit = {},
				quickfile = {},
				picker = {
					main = {
						file = false,
						current = true,
					},
					sources = {
						grep = {
							hidden = true,
							ignored = false,
							exclude = excluded_files_for_search,
						},
						files = {
							hidden = true,
							ignored = false,
							exclude = excluded_files_for_search,
						},
					},
				},
			}
		)
		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "markdown", "tex" },
			callback = function(ev)
				if ev.match == "markdown" then
					Snacks.image.config.doc.float = false
					Snacks.image.config.doc.inline = true
				elseif ev.match == "tex" then
					Snacks.image.config.doc.float = true
					Snacks.image.config.doc.inline = false
				end
			end,
		})
	end,
}
