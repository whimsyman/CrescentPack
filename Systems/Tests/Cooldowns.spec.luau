-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = M.new(2, 3)
	assert(c:spend(7, 1) and c:spend(7, 1) and not c:spend(7, 2))
	local ok, wait = c:spend(7, 3)
	assert(not ok and wait == 1 and c:spend(7, 4) and not c:spend(7, 4))
	assert(c:spend(7, 10) and c:spend(7, 10))
end
