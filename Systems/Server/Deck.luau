-- Cards | Shuffle a server-owned deck, draw without replacement and recycle discards.
-- Inject an integer random function. Keep the deck on the server and send each player only their own hand.
local Guard = require(script.Parent.Guard)
local Deck = {}
function Deck.new(cards, random)
	local stock = table.clone(cards)
	local discard = {}
	local function shuffle()
		for i = #stock, 2, -1 do
			local j = random(1, i)
			assert(Guard.integer(j, 1, i))
			stock[i], stock[j] = stock[j], stock[i]
		end
	end
	shuffle()
	local api = {}
	function api:draw(n)
		if not Guard.integer(n, 1, #stock + #discard) then
			return nil
		end
		local hand = {}
		for i = 1, n do
			if #stock == 0 then
				stock = discard
				discard = {}
				shuffle()
			end
			hand[i] = table.remove(stock)
		end
		return hand
	end
	function api:discard(card)
		assert(card ~= nil)
		table.insert(discard, card)
	end
	function api:remaining()
		return #stock, #discard
	end
	return api
end
return Deck
