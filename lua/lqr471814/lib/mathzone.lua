local util = require("lqr471814.lib.util")

--- @param envnames table
local function in_latex_env(envnames)
	local _, res = pcall(vim.fn["vimtex#delim#get_surrounding"], "env_tex")
	for _, match in ipairs(res) do
		local env = match.name
		for _, target in ipairs(envnames) do
			if target == env then
				return true
			end
		end
	end
	return false
end

local function detect_mathzone(ft)
	if ft == "tex" then
		return vim.fn["vimtex#syntax#in_mathzone"]() == 1
	end

	for _, capture in ipairs(vim.treesitter.get_captures_at_cursor(0)) do
		if capture == "markup.math" then
			return true
		end
	end
	return false
end

-- Completion and expansion share one result until the cursor or buffer changes.
local last = {}
local function in_mathzone()
	local ft = vim.bo.filetype
	if ft ~= "markdown" and ft ~= "tex" then
		return false
	end

	local buf = vim.api.nvim_get_current_buf()
	local tick = vim.api.nvim_buf_get_changedtick(buf)
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	if last.buf ~= buf or last.tick ~= tick or last.row ~= row or last.col ~= col or last.ft ~= ft then
		last.result = detect_mathzone(ft)
		last.buf, last.tick, last.row, last.col, last.ft = buf, tick, row, col, ft
	end
	return last.result
end

local function in_tex_and_outside_mathzone()
	return vim.bo.filetype == "tex" and (not in_mathzone())
end

local function in_tex_and_inside_mathzone()
	return vim.bo.filetype == "tex" and in_mathzone()
end

local function in_tex()
	return vim.bo.filetype == "tex"
end

return {
	in_latex_env = function(envs)
		return util.cache(20, function()
			return in_latex_env(envs)
		end)
	end,
	in_mathzone = in_mathzone,
	outside_mathzone = function()
		return not in_mathzone()
	end,
	in_tex_and_inside_mathzone = in_tex_and_inside_mathzone,
	in_tex_and_outside_mathzone = in_tex_and_outside_mathzone,
	in_tex = in_tex,
}
