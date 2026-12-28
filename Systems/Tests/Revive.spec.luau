-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local r = M.down(2, 0, 8, 2)
	assert(not r:start(2, 0) and r:start(1, 1))
	assert(not r:start(3, 1.5))
	assert(r:tick(2, false) == "down" and r:start(3, 3))
	assert(not r:cancel(1))
	local state, who = r:tick(5, true)
	assert(state == "revived" and who == 3 and r:tick(12, false) == "revived")
	local b = M.down(1, 2, 4, 2)
	assert(b:start(3, 4) and b:tick(6, true) == "out")
end
