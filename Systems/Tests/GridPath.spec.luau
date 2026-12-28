-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local g = M.new(3, 2)
	local a, b = { x = 0, z = 0 }, { x = 2, z = 0 }
	local lanes = { { a, b } }
	assert(#g.route(a, b) == 3)
	assert(g:reserve({ x = 1, z = 0 }, lanes))
	assert(#g.route(a, b) == 5 and not g:reserve({ x = 1, z = 1 }, lanes))
	assert(not g:reserve(a, lanes) and not g:reserve({ x = -1, z = 0 }, lanes))
	assert(g:clear({ x = 1, z = 0 }) and #g.route(a, b) == 3)
end
