-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p, v, a = { 0, 0, 0 }, { 2, 5, 0 }, { 0, -10, 0 }
	local miss = M.trace(p, v, a, 1, 0.1)
	assert(miss.point[1] == 2 and miss.point[2] == 0 and miss.velocity[2] == -5)
	local hit = M.trace(p, v, a, 1, 0.25, function(lo, hi)
		if lo[1] <= 0.75 and hi[1] >= 0.75 then
			return (0.75 - lo[1]) / (hi[1] - lo[1]), "wall"
		end
	end)
	assert(hit.hit and hit.target == "wall" and hit.point[1] == 0.75 and hit.elapsed == 0.375)
	assert(not M.trace(p, v, a, 10, 0.0001))
	assert(not M.trace(p, v, a, 1, 0.1, function()
		return 2
	end))
end
