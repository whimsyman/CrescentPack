-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = M.new(8)
	c:record(9, 80, 0)
	c:record(1, 5, 8)
	c:record(2, 5, 9)
	local payouts = c:settle(10, 7)
	assert(not payouts[9] and payouts[1] + payouts[2] == 7 and not c:settle(10, 7))
end
