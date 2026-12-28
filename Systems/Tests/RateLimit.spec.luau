-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local r = M.new(2, 1)
	assert(r:allow(1, 0, 2))
	local pass, wait = r:allow(1, 0.5)
	assert(not pass and wait == 0.5 and r:allow(2, 0.5))
	assert(r:allow(1, 1) and not r:allow(1, 0))
	r:forget(1)
	assert(r:allow(1, 1, 2))
end
