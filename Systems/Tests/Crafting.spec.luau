-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = {
		items = { ore = { stack = 9 }, bar = { stack = 2 } },
		slots = 1,
		recipes = {
			smelt = { needs = { ore = 2 }, makes = { bar = 1 } },
		},
	}
	local p = { bag = { ore = 4 } }
	assert(M.make(p, c, "smelt", 2).bag.bar == 2)
	assert(not M.make(p, c, "smelt", 1) and not M.make(p, c, "smelt", 3) and p.bag.ore == 4)
end
