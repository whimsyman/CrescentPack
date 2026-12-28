-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local e = M.new(10, 2, 1, 5)
	assert(e:spend(8, 5) and not e:spend(3, 6) and e:read(7) == 4)
	assert(e:read(20) == 10 and not e:spend(-2, 20) and not e:read(4))
end
