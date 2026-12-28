-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p = { bag = { apple = 4 }, money = { coins = 1 } }
	local store = { apple = { price = 4, currency = "coins" } }
	local catalog = { apple = { stack = 10 } }
	local n, receipt = M.sell(p, "apple", 3, 1, store, catalog, 3)
	assert(p.money.coins == 1 and n.bag.apple == 1)
	assert(n.money.coins == 13 and receipt.total == 12 and p.bag.apple == 4)
	assert(not M.sell(n, "apple", 1, 1, store, catalog, 3) and not M.sell(n, "apple", 2, 2, store, catalog, 3))
end
