-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = { pear = { duration = 8, boost = 2, stages = 4 } }
	local p = M.plant("pear", 1, c)
	assert(M.water(p, 2, c) and not M.water(p, 3, c))
	local stage, ready = M.stage(p, 7, c)
	assert(stage == 4 and ready and M.stage(p, 3, c) < 4)
end
