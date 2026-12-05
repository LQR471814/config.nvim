-- plugins that require dependencies, dependencies which may be called "bloat"
return {
	-- blink
	require("lqr471814.plugins.blink"),
	-- language server
	require("lqr471814.plugins.lsp"),
	-- markdown editing
	require("lqr471814.plugins.markdown").plugins,
	-- latex support
	require("lqr471814.plugins.latex"),
	-- treesitter walker
	-- require("lqr471814.plugins.tree-climber"),
	-- git merge tool
	require("lqr471814.plugins.diffview"),
	-- browser integration
	require("lqr471814.plugins.firenvim"),
	-- troubleshooting
	require("lqr471814.plugins.trouble"),
	-- profiling
	require("lqr471814.plugins.profile"),
	-- lean proof-assistant
	require("lqr471814.plugins.lean"),
	-- neovim dev env
	require("lqr471814.plugins.lazydev"),
	-- darkman (requires golang and linux desktop)
	require("lqr471814.plugins.darkman"),
	-- activitywatch
	require("lqr471814.plugins.aw-watcher"),
	-- support .fountain files
	{ "kblin/vim-fountain", ft = "fountain" },
	-- profiling
	require("lqr471814.plugins.profile"),
}
