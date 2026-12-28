-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local r = M.new(0, 1, { { width = 8, height = 6, minimum = 1 }, { width = 8, height = 6, minimum = 2 } }, 40, 0.5)
	local a, b = { 0, 0, 2 }, { 0, 0, -2 }
	assert(not r:cross(2, a, b, 1, 1.5) and not r:cross(1, b, a, 1, 1.5))
	assert(not r:cross(1, a, b, 1, 1.01) and not r:cross(1, a, b, 0.25, 0.5))
	local first = r:cross(1, a, b, 1, 1.5)
	assert(first.time == 1.25 and r:expected() == 2 and not r:cross(2, a, b, 2, 2.5))
	local last = r:cross(2, a, b, 3, 3.5)
	assert(last.finish == 3.25 and last.splits[1] == 3.25 and #first.splits == 0)
	assert(not r:expected() and not r:cross(1, a, b, 5, 5.5))
end
