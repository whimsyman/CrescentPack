-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local t = {}
	assert(M.record(t, 0, 0, 0, 0) and M.record(t, 2, 4, 8, 16))
	assert(not M.record(t, 1, 1, 1, 1) and M.sample(t, 1)[3] == 8 and M.sample(t, 5)[1] == 4)
	assert(M.best(nil, t)[2][1] == 2)
end
