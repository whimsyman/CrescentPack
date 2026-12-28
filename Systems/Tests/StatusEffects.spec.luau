-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local effects = {}
	for _ = 1, 3 do
		M.add(effects, "burn", 0, { duration = 4, period = 1, max = 2 })
	end
	assert(M.step(effects, 2).burn == 4 and not M.step(effects, 2).burn)
	assert(M.step(effects, 8).burn == 2 and not effects.burn)
end
