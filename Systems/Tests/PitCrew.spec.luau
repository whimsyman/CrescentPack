-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = { fuel = 65, health = 90, wear = 0.87 }
	local o = { fuel = 40, repair = true, tyres = true }
	assert(M.enter(c, 0, o) and M.update(c, 1, true, 1) == "cancelled" and c.fuel == 65)
	assert(M.enter(c, 3, o) and M.update(c, 5, true, 0) == "busy")
	assert(M.update(c, 7, true, 0) == "ready" and c.fuel == 100 and c.health == 100 and c.wear == 0)
	assert(not M.update(c, 9, true, 0))
end
