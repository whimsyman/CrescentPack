-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local e = {
		paid = true,
		id = "ivy",
		currency = "coins",
		cost = 2,
		rare = "fox",
		guarantee = 2,
		entries = { { id = "owl", weight = 1 }, { id = "fox", weight = 1 } },
	}
	local c = { items = { owl = { stack = 2 }, fox = { stack = 1 } }, slots = 2 }
	local p = { money = { coins = 4 } }
	assert(not M.preview(p, e, false))
	local a = M.roll(p, e, true, c, 0)
	assert(a.bag.owl == 1 and M.preview(a, e, true)[1].chance == 1)
	local b = M.roll(a, e, true, c, 0)
	assert(b.bag.fox == 1 and b.pity.ivy == 0 and b.money.coins == 0)
end
