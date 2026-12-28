-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local d = M.new({ "A", "K", "J" }, function(a, b)
		return b
	end)
	assert(not d:draw(4) and d:remaining() == 3)
	local cards = d:draw(2)
	d:discard(cards[1])
	local r = d:draw(2)
	assert(r[1] == "A" and r[2] == "J" and not d:draw(1))
end
