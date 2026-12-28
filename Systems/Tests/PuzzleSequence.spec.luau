-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local press = M.new({ "a", "a", "b" })
	assert(press("a") == 1 and press("a") == 2 and press("a") == 2)
	local n, solved = press("b")
	assert(n == 3 and solved and press("x") == 0)
end
