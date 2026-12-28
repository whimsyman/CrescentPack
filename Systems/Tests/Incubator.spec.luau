-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = M.start({}, 3, 2, "ice", "pup", 100, 60)
	assert(s and not M.start(s, 3, 2, "ice", "pup", 101, 10) and not M.collect(s, 2, 120))
	local fast = M.speed(s, 2, 115, 60)
	local n, id = M.collect(fast, 2, 116)
	assert(id == "pup" and not M.collect(n, 2, 150) and s[2].ready == 160)
end
