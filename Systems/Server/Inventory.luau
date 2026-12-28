-- Economy | Stackable inventory transactions with a server catalog, per-item limits and slot counts.
-- Each item has a stack size and optional limit. Reserve all output slots before consuming ingredients.
local Guard = require(script.Parent.Guard)
local Inventory = {}
function Inventory.apply(bag, delta, catalog, slots)
	if not Guard.integer(slots, 0) then
		return nil, "slots"
	end
	local nextBag = table.clone(bag)
	for id, count in delta do
		local item = catalog[id]
		if not item or not Guard.integer(count, -1000000, 1000000) then
			return nil, "item"
		end
		local n = (bag[id] or 0) + count
		if not Guard.integer(n, 0, item.limit or 1000000) then
			return nil, "quantity"
		end
		nextBag[id] = if n > 0 then n else nil
	end
	local used = 0
	for id, n in nextBag do
		local def = catalog[id]
		if not def or not Guard.integer(def.stack, 1) or not Guard.integer(n, 1, def.limit or 1000000) then
			return nil, "catalog"
		end
		used += math.ceil(n / def.stack)
	end
	if used > slots then
		return nil, "full"
	end
	return nextBag, used
end
return Inventory
