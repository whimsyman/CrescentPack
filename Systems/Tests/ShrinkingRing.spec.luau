-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local f = M.phase({ x = 0, z = 0, radius = 10 }, { x = 2, z = 1, radius = 5 }, 10, 10)
	assert(f(15).radius == 7.5 and M.damage(f(20), 2, 1, 5, 1) == 0 and M.damage(f(20), 12, 1, 5, 0.5) == 2.5)
	assert(not pcall(M.phase, f(20), f(0), 30, 5))
end
