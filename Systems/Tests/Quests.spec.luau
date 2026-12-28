-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = {
		quests = {
			intro = {
				steps = { { event = "wood", goal = 2 }, { event = "build", goal = 1 } },
				reward = {
					money = { gem = 5 },
				},
			},
		},
	}
	assert(not M.advance({}, c, "intro", "build", 10))
	local p = M.advance({}, c, "intro", "wood", 30)
	local n, done = M.advance(p, c, "intro", "build", 1)
	assert(done and n.money.gem == 5 and not M.advance(n, c, "intro", "build", 1))
end
