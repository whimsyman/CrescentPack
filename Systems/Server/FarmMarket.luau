-- Simulation | Plant, water, harvest and sell through one profile without losing a crop when storage is full.
-- Resolve ownership, reach and the server clock before calling. Persist the next profile and field revision together. Prices and yields come from config.
local Farming = require(script.Parent.Farming)
local Bag = require(script.Parent.Inventory)
local Orders = require(script.Parent.StoreOrders)
local G = require(script.Parent.Guard)
local M = {}
function M.field(p, c, bed, op, crop, revision, now)
	if
		not G.integer(bed, 1, c.beds)
		or not G.number(now, 0)
		or not G.integer(revision, 1, 1e12)
		or revision ~= (p.fieldRev or 0) + 1
	then
		return nil, "state"
	end
	local key = tostring(bed)
	local row = (p.fields or {})[key]
	local id = if row then row.id else crop
	local def = G.id(id) and c.crops[id]
	if not def then
		return nil, "crop"
	end
	local nextRow, bag = nil, p.bag or {}
	if op == "sow" and not row then
		nextRow = Farming.plant(id, now, c.crops)
		if not nextRow then
			return nil, "seed"
		end
		bag = Bag.apply(bag, { [def.seed] = -1 }, c.items, c.slots)
	elseif op == "water" and row then
		nextRow = table.clone(row)
		if not Farming.water(nextRow, now, c.crops) then
			return nil, "water"
		end
	elseif op == "harvest" and row then
		local _, ready = Farming.stage(row, now, c.crops)
		if not ready or not G.integer(def.yield, 1, 10000) then
			return nil, "harvest"
		end
		bag = Bag.apply(bag, { [id] = def.yield }, c.items, c.slots)
	else
		return nil, "operation"
	end
	if not bag then
		return nil, "bag"
	end
	local n = table.clone(p)
	n.fields = table.clone(p.fields or {})
	n.fields[key] = nextRow
	n.bag = bag
	n.fieldRev = revision
	return n
end
function M.sell(p, c, crop, quantity, revision)
	if not G.id(crop) or not c.crops[crop] then
		return nil, "crop"
	end
	return Orders.sell(p, crop, quantity, revision, c.prices, c.items, c.slots)
end
return M
