-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local j = M.new(1, 0.1, 0.14)
	M.tick(j, 0, true, false)
	assert(M.tick(j, 0.08, false, true) == "ground" and M.tick(j, 0.5, false, true) == "air")
	assert(not M.tick(j, 0.8, false, true) and M.tick(j, 0.9, true, false) == "ground")
	assert(not M.tick(j, 0.905, true, true) and not M.tick(j, 0.6, false, true))
end
