-- Progression | Reset selected resources for a permanent multiplier after a rising threshold.
-- Choose exactly which balances reset. Persist the new rank before applying the multiplier to production.
local Guard = require(script.Parent.Guard)
local Prestige = {}
function Prestige.cost(rank, c)
	if not Guard.integer(rank, 0, c.max - 1) then
		return nil
	end
	local cost = math.ceil(c.base * c.growth ^ rank)
	if Guard.integer(cost, 1, 1e12) then
		return cost
	end
	return nil
end
function Prestige.reset(p, c)
	local rank = p.rank or 0
	local cost = Prestige.cost(rank, c)
	if not cost or (p.money[c.currency] or 0) < cost then
		return nil
	end
	local n = table.clone(p)
	n.rank = rank + 1
	n.money = table.clone(p.money)
	n.money[c.currency] = 0
	for _, id in c.alsoReset or {} do
		n.money[id] = 0
	end
	return n, 1 + n.rank * c.bonus
end
return Prestige
