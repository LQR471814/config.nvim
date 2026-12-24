local Keymap = {}

local function make_opts(options, unique, buffer)
	local opts = { silent = true }
	if options then
		for name, value in pairs(options) do
			opts[name] = value
		end
	end
	if buffer == true then
		buffer = opts.buffer or true
	end
	opts.buffer = buffer
	opts.unique = unique
	return opts
end

-- Map globally, throwing an error if already mapped.
---@param options? vim.keymap.set.Opts
function Keymap.map(mode, key, action, options)
	vim.keymap.set(mode, key, action, make_opts(options, true, false))
end

-- Map in a buffer, throwing an error if already mapped.
---@param options? vim.keymap.set.Opts
function Keymap.buffer_map(mode, key, action, options, buffer_no)
	vim.keymap.set(mode, key, action, make_opts(options, true, buffer_no or true))
end

-- Map globally, allowing overwrites.
---@param options? vim.keymap.set.Opts
function Keymap.overwrite_map(mode, key, action, options)
	vim.keymap.set(mode, key, action, make_opts(options, false, false))
end

-- Map in a buffer, allowing overwrites.
---@param options? vim.keymap.set.Opts
function Keymap.overwrite_buffer_map(mode, key, action, options, buffer_no)
	vim.keymap.set(mode, key, action, make_opts(options, false, buffer_no or true))
end

-- remove a keymap globally
function Keymap.unmap(modes, key)
	local ok, _ = pcall(function()
		vim.keymap.del(modes, key)
	end)
	return ok
end

-- remove a keymap for the current buffer
function Keymap.buffer_unmap(modes, key, buffer_no)
	local ok, _ = pcall(function()
		vim.keymap.del(modes, key, {
			buffer = buffer_no or true,
		})
	end)
	return ok
end

return Keymap
