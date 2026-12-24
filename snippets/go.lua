local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local fmta = require("luasnip.extras.fmt").fmta

return {
	s(
		{ trig = "iferr", snippetType = "autosnippet" },
		fmta(
			[[
        if err != nil {
            return
        }

    ]],
			{}
		)
	),
	s(
		{ trig = "ifret", snippetType = "autosnippet" },
		fmta(
			[[
        if err != nil {
            return <>
        }

    ]],
			{ i(1) }
		)
	),
	s(
		{ trig = "ifthen", snippetType = "autosnippet" },
		fmta(
			[[
        if err != nil {
            <>
        }

    ]],
			{ i(1) }
		)
	),
	s(
		{ trig = "ifpanic", snippetType = "autosnippet" },
		fmta(
			[[
        if err != nil {
            panic(err)
        }

    ]],
			{}
		)
	),
	s(
		{ trig = "iftfat", snippetType = "autosnippet" },
		fmta(
			[[
        if err != nil {
            t.Fatal(err)
        }

    ]],
			{}
		)
	),
	s(
		{ trig = "errf", snippetType = "autosnippet" },
		fmta(
			[[
        err = fmt.Errorf("<>: %w", <>)
    ]],
			{ i(1), i(2, "err") }
		)
	),
}
