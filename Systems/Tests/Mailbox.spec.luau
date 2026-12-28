-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local box = M.queue({}, "gift", 70, { Coins = 10 }, { Apple = 3 })
	local catalog = { Apple = { stack = 2 } }
	assert(not M.claim(box, "gift", 30, {}, {}, catalog, 1))
	local r = M.claim(box, "gift", 31, {}, {}, catalog, 2)
	assert(r.wallet.Coins == 10 and r.bag.Apple == 3)
	assert(not M.claim(r.box, "gift", 32, r.wallet, r.bag, catalog, 2))
	assert(not M.queue(r.box, "gift", 90, {}, {}))
	assert(not M.claim(box, "gift", 70, {}, {}, catalog, 2))
end
