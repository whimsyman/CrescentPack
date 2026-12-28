-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = {
		beds = 2,
		crops = { pear = { duration = 8, boost = 3, stages = 4, yield = 2, seed = "seed" } },
		items = { pear = { stack = 5 }, seed = { stack = 10 } },
		slots = 1,
		prices = { pear = { price = 4, currency = "coins" } },
	}
	local p = { bag = { seed = 2 } }
	local a = M.field(p, c, 1, "sow", "pear", 1, 10)
	assert(a.bag.seed == 1 and p.bag.seed == 2 and not M.field(a, c, 1, "sow", "pear", 2, 11))
	local b = M.field(a, c, 1, "water", nil, 2, 11)
	assert(a.fields["1"].ready == 18 and b.fields["1"].ready == 15)
	assert(not M.field(b, c, 1, "harvest", nil, 3, 14) and not M.field(b, c, 1, "harvest", nil, 3, 15))
	c.slots = 2
	local d = M.field(b, c, 1, "harvest", nil, 3, 15)
	assert(d.bag.pear == 2 and not d.fields["1"] and not M.field(d, c, 1, "harvest", nil, 3, 15))
	local sale = M.sell(d, c, "pear", 2, 1)
	assert(sale.money.coins == 8 and not sale.bag.pear and not M.sell(sale, c, "pear", 1, 1))
end
