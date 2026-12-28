-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local path = { { 0, 0, 0 }, { 0, 0, 0 }, { 3, 4, 0 }, { 3, 4, 6 }, { 0, 0, 6 } }
	local r = M.new(path)
	path[2][1] = 622
	assert(r:length() == 16)
	local a, dir, seg = r:at(2.5)
	assert(a[1] == 1.5 and a[2] == 2 and dir[2] == 0.8 and seg == 2)
	dir[2] = 5
	local corner, tangent = r:at(5)
	assert(corner[1] == 3 and tangent[3] == 1)
	local d, err, q = r:nearest({ 0, 0, 5.9 })
	assert(d == 16 and err < 0.11 and q[3] == 6)
	local early = r:nearest({ 0, 0, 5.9 }, 0, 4)
	assert(early == 0)
	assert(r:nearest({ 3, 4, 3 }, 5, 10) == 8)
	assert(not r:nearest({ 0, 0, 1 }, 12, 10) and not r:at(0 / 0))
	assert(not pcall(M.new, { { 1, 1, 1 }, { 1, 1, 1 } }) and not pcall(M.new, { { 1, 1, 1 }, { 1, math.huge, 1 } }))
end
