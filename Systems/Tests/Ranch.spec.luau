-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s, n = M.advance({ last = 0, feed = 6, stock = 1 }, 25, 10, 4)
	assert(n == 2 and s.progress == 5 and s.feed == 4)
	s = M.advance(s, 200, 10, 4)
	assert(s.stock == 4 and s.progress == 0)
	s.stock = 0
	assert(M.advance(s, 201, 10, 4).stock == 0 and not M.advance(s, 199, 10, 4))
end
