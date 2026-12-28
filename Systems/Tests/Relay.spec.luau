-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = M.new({ 4, 7, 6 }, 10)
	assert(not M.pass(s, 4, 6, true, 22, 1) and not M.pass(s, 4, 7, true, 11, 2))
	assert(M.pass(s, 4, 7, true, 22, 1) and M.pass(s, 7, 6, true, 28, 1))
	assert(M.pass(s, 6, nil, true, 34, 1) and s.finish == 24 and s.splits[2] == 6)
	assert(not M.pass(s, 6, nil, true, 35, 1))
end
