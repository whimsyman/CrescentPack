-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local nodes = {
		A = { draw = 0, supply = 8, priority = 0 },
		B = { draw = 5, supply = 0, priority = 1 },
		C = { draw = 6, supply = 0, priority = 2 },
		D = { draw = 1, supply = 0, priority = 4 },
	}
	local on, free = M.solve(nodes, { { "A", "B" }, { "B", "C" }, { "A", "C" } })
	assert(on.C and not on.B and not on.D and free.A == 2)
	assert(not M.solve(nodes, { { "A", "Missing" } }))
end
