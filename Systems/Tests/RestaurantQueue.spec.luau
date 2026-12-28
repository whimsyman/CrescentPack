-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local q = M.new({ Patio = 4, A = 2, B = 2 })
	assert(q:join("Big", 4, 0, 20) and q:join("Pair", 2, 0, 20))
	local result = q:seat(1)
	assert(result[1].tableId == "Patio" and result[2].tableId == "A")
	assert(q:join("Bigger", 4, 1, 2))
	assert(not q:join("Pair", 1, 2, 8))
	assert(q:seat(3)[1].left == "Bigger" and q:leave("Big"))
	assert(q:join("Big", 4, 3, 10) and q:seat(4)[1].tableId == "Patio")
end
