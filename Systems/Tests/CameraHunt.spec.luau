-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local check = M.new(90, 1, 3, 100, 0.25)
	local best, frame = check(0, 0, 20, 5, true)
	assert(best == 100 and frame.x == 0.5 and frame.y == 0.5)
	assert(check(0, 0, 20, 1, true) < best and check(4, 3, 20, 5, true) < best)
	assert(not check(0, 0, 20, 5, false) and not check(0, 0, -20, 5, true))
	assert(not check(14, 0, 20, 5, true) and not check(0, -19, 20, 2, true))
	assert(not check(0, 0, 4, 4, true) and not check(0 / 0, 0, 4, 1, true))
	local wide = M.new(90, 2, 1, 100, 0.25)
	local portrait = M.new(90, 0.5, 1, 100, 0.25)
	assert(wide(15, 0, 20, 5, true) and not portrait(9, 0, 20, 4, true))
end
