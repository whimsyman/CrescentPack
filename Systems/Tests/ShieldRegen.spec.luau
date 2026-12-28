-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = M.new(30, 5, 2, 0)
	local through, broke = M.step(s, 1, 50)
	assert(through == 20 and broke)
	local _, again = M.step(s, 2, 3)
	assert(not again and M.step(s, 5, 2) == 0 and s.value == 3)
	assert(not M.step(s, 3, 4))
end
