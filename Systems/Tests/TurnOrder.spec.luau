-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local t = M.new({ 9, 2, 7 }, 0, 5)
	assert(not t:advance(9, 2, 3) and t:advance(9, 1, 4) and t:active() == 2)
	assert(t:leave(9, 6) and t:active() == 2 and t:tick(9) and t:active() == 7)
	t:leave(7, 10)
	t:leave(2, 11)
	assert(not t:active() and not t:tick(99))
end
