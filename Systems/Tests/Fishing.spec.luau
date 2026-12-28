-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local f = M.new({ minWait = 2, maxWait = 4, window = 1, fish = { { id = "cod", weight = 2 } } })
	assert(f:cast(1, 0, 0.5) == 3 and not f:reel(1, 1, 0))
	assert(f:cast(1, 3, 0) == 5 and f:reel(1, 6, 0.7) == "cod" and not f:reel(1, 6, 0))
end
