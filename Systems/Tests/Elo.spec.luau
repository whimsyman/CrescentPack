-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local a, b, d = M.update(1000, 1000, 1, 32)
	assert(d == 16 and a + b == 2000 and M.update(1000, 1000, 0.5, 32) == 1000)
	assert(not M.update(1, 2, 3, 4))
end
