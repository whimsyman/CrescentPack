-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	assert(M.id("iron_ore") and not M.id("../x"))
	assert(not M.number(0 / 0) and not M.number(math.huge))
	assert(M.integer(5, 1, 6) and not M.integer(2.5) and not M.integer("1"))
	assert(not M.only({ price = 1 }, { item = true }))
end
