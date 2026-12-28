-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p = M.new(0.25, 0.5, 0.75, 90)
	assert(p:begin(1))
	assert(not p:begin(1.2))
	assert(not p:intercept(1.1, 0, 1, 0, 3))
	assert(not p:intercept(1.25, 0, 1, 0, -3))
	assert(p:intercept(1.3, 0, 1, 1, 2))
	assert(not p:intercept(1.4, 0, 1, 1, 2))
	assert(p:begin(2.5))
	assert(not p:intercept(3.25, 0, 1, 0, 1))
end
