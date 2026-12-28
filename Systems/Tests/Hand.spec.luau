-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local deck = {
		draw = function(_, n)
			return table.create(n, "spark")
		end,
	}
	local h = assert(M.draw(M.new(3), deck, 2))
	local cat = { spark = { cost = 2 } }
	assert(not M.draw(h, deck, 2) and not M.play(h, 1, 1, 1, cat))
	local n, mp, card = M.play(h, 1, 1, 3, cat)
	assert(mp == 1 and card == "spark" and #n.cards == 1 and #h.cards == 2)
	assert(not M.play(n, 1, 1, 3, cat))
end
