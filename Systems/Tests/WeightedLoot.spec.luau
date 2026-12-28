-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local pool = { { id = "A", weight = 1 }, { id = "B", weight = 3 } }
	assert(M.odds(pool)[2].chance == 0.75)
	assert(M.draw(pool, 0) == "A" and M.draw(pool, 0.25) == "B")
	assert(not M.draw(pool, 1) and not M.draw({}, 0.1))
end
