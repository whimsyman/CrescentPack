-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local admit = M.new(1, 2, 2)
	assert(not admit("a", 0.9) and admit("a", 1) and not admit("a", 1.1))
	assert(admit("b", 1.45) and not admit("c", 1.5) and not admit("d", 3))
end
