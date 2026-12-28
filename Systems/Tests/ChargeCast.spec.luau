-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = {}
	assert(M.begin(s, "fire", 4, 1, 3, 5) and not M.begin(s, "bad", 5, 1, 3, 5))
	assert(not M.release(s, "bad", 6) and M.release(s, "fire", 6) == 0.5)
	assert(not M.release(s, "fire", 6))
	assert(M.begin(s, "next", 7, 1, 3, 5) and not M.release(s, "next", 13))
end
