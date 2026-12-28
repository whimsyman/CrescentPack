-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p = { food = 20, water = 2, hp = 100 }
	local a = M.tick(p, 5, { foodRate = 1, waterRate = 1, damage = 3 })
	assert(a.food == 15 and a.hp == 91 and a.water == 0)
	assert(M.consume(a, { water = 160 }).water == 100)
end
