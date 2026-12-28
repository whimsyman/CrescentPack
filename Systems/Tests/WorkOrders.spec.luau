-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local j = M.start(4, 0, 20, { { station = "Mill", time = 3 }, { station = "Oven", time = 4 } })
	assert(not j:begin(4, "Oven", 0))
	assert(j:begin(4, "Mill", 1) and not j:finish(5, "Mill", 4, true))
	assert(not j:finish(4, "Mill", 2, true))
	assert(j:finish(4, "Mill", 4, true).station == "Oven")
	assert(j:begin(4, "Oven", 4) and not j:finish(4, "Oven", 8, false))
	assert(j:begin(4, "Oven", 9))
	local done = j:finish(4, "Oven", 14, true)
	assert(done.done and done.bonus == 30 and not j:finish(4, "Oven", 15, true))
end
