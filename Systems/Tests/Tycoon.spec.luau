-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = { mine = { cost = 5, rate = 1 }, mill = { cost = 15, rate = 4, needs = { "mine" } } }
	local p = { money = { cash = 20 } }
	assert(not M.buy(p, "mill", c))
	local a = M.buy(p, "mine", c)
	assert(not M.buy(a, "mine", c))
	local b = M.buy(a, "mill", c)
	assert(b.money.cash == 0 and M.rate(b, c) == 5)
end
