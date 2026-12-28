-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local e = { { x = 1, z = 2, hp = 8, progress = 3, id = 1 }, { x = 4, z = 1, hp = 3, progress = 8, id = 2 } }
	assert(M.pick(e, 0, 0, 6, "near").id == 1 and M.pick(e, 0, 0, 6, "first").id == 2)
	e[2].hidden = true
	assert(M.pick(e, 0, 0, 6, "first").id == 1 and not M.pick(e, 0, 0, 1, "last"))
end
