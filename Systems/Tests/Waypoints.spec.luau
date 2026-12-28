-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local f, d = M.new({ { 0, 0, 0 }, { 0, 0, 0 }, { 0, 3, 4 }, { 5, 3, 4 } })
	assert(d == 10 and f(7)[1] == 2)
	local p, done = f(15)
	assert(p[1] == 5 and done)
end
