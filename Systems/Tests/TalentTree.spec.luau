-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local defs = {
		base = { costs = { 1, 2 } },
		a = { costs = { 3 }, needs = { base = 2 }, branch = "path" },
		b = {
			costs = { 1 },
			branch = "path",
		},
	}
	local p = { points = 7 }
	assert(not M.buy(p, "a", defs))
	local n = M.buy(M.buy(p, "base", defs), "base", defs)
	local a = M.buy(n, "a", defs)
	assert(a.points == 1 and not M.buy(a, "b", defs) and not M.buy(n, "base", defs) and not p.talents)
end
