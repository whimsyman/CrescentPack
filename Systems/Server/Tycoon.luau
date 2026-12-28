-- Tycoon | Buy machines through a prerequisite graph and calculate passive production.
-- Keep the build graph server-side and validate plot ownership. Separate production accounting from physical conveyor effects.
local Wallet = require(script.Parent.Wallet)
local Guard = require(script.Parent.Guard)
local T = {}
function T.buy(p, id, c)
	local item = c[id]
	local built = p.built or {}
	if not item or built[id] or not Guard.integer(item.cost, 0) then
		return nil
	end
	for _, need in item.needs or {} do
		if not built[need] then
			return nil
		end
	end
	local b = Wallet.apply(p.money, { [item.currency or "cash"] = -item.cost })
	if not b then
		return nil
	end
	local n = table.clone(p)
	n.built = table.clone(built)
	n.built[id] = true
	n.money = b
	return n
end
function T.rate(p, c)
	local total = 0
	for id, enabled in p.built or {} do
		if enabled and c[id] then
			total += c[id].rate or 0
		end
	end
	return total
end
return T
