-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p = { { id = 1, nearest = 10 }, { id = 2, nearest = 99, visible = true }, { id = 3, nearest = 45 } }
	assert(M.pick(p, 50, 20, 10) == 3)
	p[3].used = 47
	assert(M.pick(p, 50, 20, 10) == 2)
	p[2].blocked = true
	assert(not M.pick(p, 50, 20, 10))
end
