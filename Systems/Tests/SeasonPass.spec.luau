-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = {
		season = {
			id = "rain",
			track = { { points = 30, free = { money = { g = 2 } }, premium = { money = {
				g = 4,
			} } } },
		},
	}
	local a = M.claim({ points = { rain = 30 } }, c, 1, "free", false)
	assert(not M.claim(a, c, 1, "free", false) and not M.claim(a, c, 1, "premium", false))
	assert(M.claim(a, c, 1, "premium", true).money.g == 6)
end
