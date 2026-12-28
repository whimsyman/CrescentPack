-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local catalog = { Gate = { w = 2, d = 1, price = 4 } }
	local x =
		{ { id = "a", item = "Gate", x = 0, z = 0, turn = 0 }, { id = "b", item = "Gate", x = 2, z = 0, turn = 1 } }
	local plan = M.audit(3, 3, x, catalog, 10)
	assert(plan.cost == 8)
	assert(not M.audit(3, 3, x, catalog, 5))
	x[2].x = 0
	assert(not M.audit(3, 3, x, catalog, 10) and plan.placements[2].x == 2)
	x[2].price = 0
	assert(not M.audit(3, 3, x, catalog, 10))
end
