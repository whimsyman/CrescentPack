-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local g = M.new(4, 4)
	assert(g:place("a", 0, 1, 1, 3, 1) and not g:place("b", 2, 1, 1, 1, 0))
	assert(not g:place("b", 3, 3, 1, 2, 0) and g:remove("a") and g:place("b", 2, 1, 2, 2, 0))
end
