-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local frames = {
		{ at = 1, id = "impact" },
		{ at = 0, id = "dust" },
		{ at = 1, id = "spark" },
		{ at = 0.25, id = "wind", hold = 2 },
		{ at = 0.1, id = "flash", hold = 0.2 },
	}
	local c = M.new(frames, 0.3)
	frames[1].id = "wrong"
	local events = c:advance(1.125)
	assert(#events == 3 and events[1].id == "wind" and events[1].age == 0.875 and events[1].remaining == 1.125)
	assert(events[2].id == "impact" and events[3].id == "spark" and c:exhausted())
	assert(#c:advance(1.125) == 0 and not c:advance(0.2))
	local c2 = M.new(frames, 0)
	assert(c2:advance(0)[1].id == "dust")
	assert(#c2:advance(0) == 0)
	c2:cancel()
	assert(c2:exhausted() and not c2:advance(1))
	assert(not pcall(M.new, { { at = 0 / 0, id = "x" } }, 0))
end
