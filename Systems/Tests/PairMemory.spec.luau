-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = M.new({ "a", "b", "a", "b" }, 2, 1)
	assert(M.flip(s, 1, 1, 0) == "a" and not M.flip(s, 1, 1, 0))
	assert(M.flip(s, 1, 2, 1) and not M.advance(s, 1.5) and M.advance(s, 2))
	assert(s.seat == 2 and M.flip(s, 2, 1, 3) and M.flip(s, 2, 3, 4))
	assert(s.scores[2] == 1 and M.advance(s, 6) and not M.flip(s, 2, 3, 7))
end
