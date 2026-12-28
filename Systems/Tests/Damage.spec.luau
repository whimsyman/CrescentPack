-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local t = { hp = 12, shield = 4, armor = 100, immuneUntil = 2 }
	assert(not M.resolve(t, 10, 1) and not M.resolve(t, 0 / 0, 3))
	local a, r = M.resolve(t, 20, 2)
	assert(a.hp == 6 and a.shield == 0 and r.blocked == 4 and t.hp == 12)
	local b, k = M.resolve(a, 50, 3)
	assert(k.knockout and not M.resolve(b, 1, 4))
end
