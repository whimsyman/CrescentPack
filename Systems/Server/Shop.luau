-- Economy | Purchase server-priced items in batches with balance and capacity checks.
-- The client sends a product ID and quantity. Resolve trusted prices, unlocks and stock on the server before applying the purchase.
local Guard = require(script.Parent.Guard)
local Rewards = require(script.Parent.Rewards)
local Shop = {}
function Shop.buy(profile, config, id, n)
	if not Guard.id(id) or not Guard.integer(n, 1, 99) then
		return nil, "request"
	end
	local offer = config.shop[id]
	if not offer or not Guard.integer(offer.price, 1) or not Guard.id(offer.currency) then
		return nil, "offer"
	end
	if (profile.level or 1) < (offer.level or 1) then
		return nil, "locked"
	end
	return Rewards.apply(
		profile,
		{ money = { [offer.currency] = -n * offer.price }, items = { [offer.item] = n } },
		config
	)
end
return Shop
