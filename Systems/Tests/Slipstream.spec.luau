-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local draft = M.new(5, 34, 4, 0.2, 1, 0.5)
	local function step(dt)
		return draft:sample(dt, 5, 0, 0, 15, 16, 1, true)
	end
	assert(step(0.5) == 1.1 and step(0.5) == 1.2 and step(0.5) == 1.2)
	assert(not step(-1) and not step(1))
	local scale, active = draft:sample(0.25, 5, 0, 0, 15, 16, 1, false)
	assert(not active and scale == 1.1)
	assert(draft:sample(0.25, 6, 0, 5, 15, 16, 1, true) == 1)
	assert(draft:sample(0.25, 6, 0, 0, 15, 16, -1, true) == 1)
	assert(draft:sample(0.25, 6, 0 / 0, 0, 15, 16, 1, true) == 1)
	assert(draft:sample(0.25, 6, 2, 0, 1, 8, 1, true) == 1)
	step(0.5)
	draft:reset()
	assert(step(0) == 1)
end
