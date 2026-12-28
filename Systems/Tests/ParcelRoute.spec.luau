-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local manifest = { { id = "Yard", kg = 8, by = 10, fee = 40 }, { id = "Inn", kg = 3, by = 20, fee = 20 } }
	assert(not M.load(manifest, 10, 1))
	local deliver = M.load(manifest, 12, 1)
	assert(not deliver("Inn", 2, 1) and not deliver("Yard", 2, 10))
	local r = deliver("Yard", 10, 2)
	assert(r.remaining == 3 and r.earned == 40 and r.nextId == "Inn")
	assert(not deliver("Yard", 12, 1))
	r = deliver("Inn", 21, 0)
	assert(r.done and r.late and r.earned == 12)
end
