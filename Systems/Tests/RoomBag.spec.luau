-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local rooms = {
		{ id = "bend", entry = "small", weight = 3, cost = 2 },
		{ id = "hall", entry = "small", weight = 1, cost = 1 },
	}
	local r, b = M.choose(rooms, "small", 2, {}, 0.75)
	assert(r.id == "hall" and b == 1)
	assert(M.choose(rooms, "small", 5, { "bend" }, 0).id == "hall")
	assert(not M.choose(rooms, "big", 4, {}, 0))
end
