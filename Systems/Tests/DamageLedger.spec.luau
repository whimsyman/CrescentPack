-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = {}
	M.record(s, 7, 99, 1)
	for i = 1, 3 do
		assert(M.record(s, i, 5, 11))
	end
	local split = M.settle(s, 13, 4, 10)
	assert(split[1] == 4 and split[2] == 3 and split[3] == 3 and not split[7])
	assert(not next(M.settle(s, 14, 5, 10)))
end
