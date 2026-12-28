-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local a, b =
		{},
		{ { id = "jab", recovery = 1, window = 1, power = 2 }, { id = "finish", recovery = 2, window = 2, power = 5 } }
	assert(M.hit(a, b, "jab", 1) == 1 and not M.hit(a, b, "finish", 1.5))
	assert(M.hit(a, b, "finish", 2) == 2 and M.hit(a, b, "jab", 7) == 1)
end
