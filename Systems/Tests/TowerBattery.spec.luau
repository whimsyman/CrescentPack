-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local a = { x = 0, z = 0, id = 1, period = 1, power = 4, range = 8, mode = "first" }
	local b = table.clone(a)
	b.id = 2
	local enemies = { { id = 3, hp = 3, x = 1, z = 2, progress = 5 }, { id = 4, hp = 8, x = 1, z = 1, progress = 2 } }
	local t, e, hits = M.tick({ a, b }, enemies, 1)
	assert(hits[1].target == 3 and hits[1].knockout and hits[2].target == 4)
	assert(e[2].hp == 4 and enemies[1].hp == 3 and not a.nextAt)
	local _, _, cool = M.tick(t, e, 1.1)
	assert(#cool == 0)
	local _, _, blocked = M.tick(t, e, 2, function()
		return false
	end)
	assert(#blocked == 0)
	local _, _, final = M.tick(t, e, 100)
	assert(#final == 1 and final[1].knockout)
end
