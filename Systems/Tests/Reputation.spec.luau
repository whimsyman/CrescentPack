-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local levels = { { id = "crew", at = 5 }, { id = "chief", at = 15 } }
	local p, g = M.change({ value = 0 }, 20, levels)
	assert(#g == 2 and p.rank == "chief")
	p = M.change(p, -15, levels)
	assert(p.rank == "crew")
	local n, again = M.change(p, 13, levels)
	assert(n.rank == "chief" and #again == 0 and not M.change(n, 0 / 0, levels))
end
