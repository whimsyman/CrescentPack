-- Cards | Manage private hands with draw limits, card costs and single-use turn revisions.
-- Keep the deck and discard pile on the server. Commit a returned hand before broadcasting a card animation.
local Guard = require(script.Parent.Guard)
local Hand = {}
function Hand.new(cap)
	assert(Guard.integer(cap, 1, 80))
	return { cards = {}, cap = cap, revision = 0 }
end
function Hand.draw(hand, deck, count)
	if not Guard.integer(count, 1, hand.cap - #hand.cards) then
		return nil, "full"
	end
	local cards = deck:draw(count)
	if not cards then
		return nil, "empty"
	end
	local n = table.clone(hand)
	n.cards = table.clone(hand.cards)
	for _, card in cards do
		table.insert(n.cards, card)
	end
	n.revision += 1
	return n
end
function Hand.play(hand, revision, index, mana, catalog)
	if hand.revision ~= revision or not Guard.integer(index, 1, #hand.cards) then
		return nil, "stale"
	end
	local key = hand.cards[index]
	local def = catalog[key]
	if not def or not Guard.integer(mana, 0, 1e6) or not Guard.integer(def.cost, 0, mana) then
		return nil, "cost"
	end
	local n = table.clone(hand)
	n.cards = table.clone(hand.cards)
	table.remove(n.cards, index)
	n.revision += 1
	return n, mana - def.cost, key
end
return Hand
