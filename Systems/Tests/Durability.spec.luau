-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local t, last = M.use({ remaining = 2 }, 2)
	assert(last and not M.use(t, 1))
	local d = { max = 11, fixPer = 5, part = "ore" }
	local items = { ore = { stack = 10 } }
	assert(not M.repair(t, { ore = 2 }, d, items, 2))
	local repaired, bag = M.repair(t, { ore = 3 }, d, items, 2)
	assert(repaired.remaining == 11 and not bag.ore and t.remaining == 0)
end
