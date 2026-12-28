-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = M.new()
	for _ = 1, 10 do
		M.step(s, 40, 24, 0.1, true, false)
	end
	assert(s.pending > 20 and not M.step(s, 40, 24, 0.5, true, false))
	for _ = 1, 3 do
		assert(M.step(s, 40, 0, 0.2, true, false) == 0)
	end
	assert(M.step(s, 40, 0, 0.2, true, false) > 20 and s.pending == 0)
	M.step(s, 40, 20, 0.2, true, false)
	assert(M.step(s, 40, 20, 0.2, true, true) == 0 and s.pending == 0)
end
