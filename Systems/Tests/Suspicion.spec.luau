-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local a = M.tick({}, 0.2, 0, 1)
	assert(a.mode == "search")
	a = M.tick(a, 1, 1, 0)
	assert(a.mode == "chase")
	a = M.tick(a, 1, 0, 0)
	assert(a.mode == "chase")
	for _ = 1, 4 do
		a = M.tick(a, 1, 0, 0)
	end
	assert(a.mode == "patrol")
end
