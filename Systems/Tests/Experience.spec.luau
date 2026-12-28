-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p, n = M.award({}, 35, { 10, 20, 60 })
	assert(p.level == 3 and p.xp == 5 and n == 2)
	assert(M.award(p, 90, { 10, 20, 60 }).xp == 0 and not M.award(p, -4, {}))
end
