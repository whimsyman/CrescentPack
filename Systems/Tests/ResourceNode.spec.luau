-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local rock = M.new(6, 20)
	assert(rock:hit(4, 0) == 4 and rock:hit(4, 1) == 2 and rock:hit(1, 20) == 0)
	assert(rock:hit(1, 21) == 1 and rock:hit(-5, 22) == 0)
end
