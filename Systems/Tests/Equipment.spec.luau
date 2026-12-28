-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local d = { hat = { slot = "head", bonus = { armor = 3 } } }
	local p = M.equip({ bag = { hat = 1 } }, d, "head", "hat")
	assert(M.stats(p, d).armor == 3 and not M.equip(p, d, "hand", "hat"))
	assert(not M.stats(M.equip(p, d, "head", nil), d).armor)
end
