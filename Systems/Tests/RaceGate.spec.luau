-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local a, b = { -8, 0, 3 }, { 8, 0, -3 }
	local ok, t = M.hit(a, b, 5, 7, 28)
	assert(ok and t == 0.5 and not M.hit(b, a, 5, 7, 28))
	assert(not M.hit(a, b, 5, 7, 7))
	assert(not M.hit({ 3, 1, 1 }, { 3, 1, 0 }, 5, 7, 9))
end
