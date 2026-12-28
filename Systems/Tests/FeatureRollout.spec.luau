-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local a = M.bucket(55, "race")
	assert(a == M.bucket(55, "race") and a >= 0 and a < 10000)
	assert(not M.active(55, "race", { basisPoints = 0 }))
	assert(M.active(55, "race", { basisPoints = 10000 }))
	assert(not M.active(55, "race", { basisPoints = 10000, off = { [55] = true } }))
	local unique = {}
	local count = 0
	for id = 10000, 10099 do
		local bucket = math.floor(M.bucket(id, "race") / 1000)
		if not unique[bucket] then
			unique[bucket] = true
			count += 1
		end
	end
	assert(count >= 8)
	assert(not M.active(55, "race", { basisPoints = 0, on = { [55] = true }, off = { [55] = true } }))
end
