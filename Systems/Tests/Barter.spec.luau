-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c =
		{ items = { red = { stack = 5, trade = true }, blue = { stack = 4, trade = true, paid = true } }, slots = 1 }
	local a, b = { red = 2 }, { blue = 1 }
	assert(not M.preview(a, b, a, b, c, true, false))
	local l, r = M.preview(a, b, a, b, c, true, true)
	assert(l.blue == 1 and r.red == 2 and a.red == 2 and not M.preview(a, b, { red = 3 }, b, c, true, true))
end
