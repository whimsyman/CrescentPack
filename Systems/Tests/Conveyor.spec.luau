-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local b = M.new(2, 1)
	local k = b:emit(1, 3)
	assert(k and not b:emit(1, 3) and b:boost(k, "a", 2) and not b:boost(k, "a", 2))
	assert(b:collect(2) == 0 and b:collect(3) == 6 and b:collect(4) == 0)
end
