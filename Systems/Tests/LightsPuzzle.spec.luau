-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = M.new(3, 4, { 3 })
	assert(s.on[3] and s.on[6] and not s.on[4])
	assert(not M.press(s, 13))
	local out, won = M.press(s, 3)
	assert(won and out.moves == 1 and s.moves == 0)
end
