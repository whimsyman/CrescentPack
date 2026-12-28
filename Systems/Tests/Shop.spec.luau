-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c =
		{ slots = 2, items = { axe = { stack = 1 } }, shop = { buy = { price = 5, currency = "gold", item = "axe" } } }
	local p = { money = { gold = 10 } }
	assert(M.buy(p, c, "buy", 2).bag.axe == 2)
	assert(not M.buy(p, c, "buy", -1) and not M.buy(p, c, "missing", 1) and not M.buy(p, c, "buy", 3))
end
