-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = { days = { { money = { gold = 1 } }, { money = { gold = 2 } } } }
	local a = M.claim({}, 86399, c)
	assert(not M.claim(a, 86399, c))
	local b = M.claim(a, 86400, c)
	assert(b.streak == 2 and b.money.gold == 3 and M.claim(b, 86400 * 4, c).streak == 1)
end
