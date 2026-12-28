-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local w = M.new({ { count = 3, enemy = "bee", interval = 1 } }, 2, 4)
	local who, n = w:step(10, 0)
	assert(who == "bee" and n == 1)
	local _, more = w:step(15, 1)
	assert(more == 1 and w:step(16, 2) == "wait")
	w:step(17, 0)
	assert(w:step(19, 1) == "clear" and w:step(20, 0) == "complete")
end
