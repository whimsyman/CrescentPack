-- Economy | Validate a two-way item exchange and prepare both updated bags together.
-- Use only for same-server exchanges with a durable transaction coordinator. Recheck paid-item policy on both sides and reserve both profiles before commit.
local Inventory = require(script.Parent.Inventory)
local Guard = require(script.Parent.Guard)
local Barter = {}
function Barter.preview(a, b, giveA, giveB, c, policyA, policyB)
	if a == b then
		return nil
	end
	local da, db = {}, {}
	local function collect(from, offer, own, other)
		for id, n in offer do
			local item = c.items[id]
			if not item or not item.trade or not Guard.integer(n, 1, 1000000) or n > (from[id] or 0) then
				return false
			end
			if item.paid and not (policyA == true and policyB == true) then
				return false
			end
			own[id] = (own[id] or 0) - n
			other[id] = (other[id] or 0) + n
		end
		return true
	end
	if not collect(a, giveA, da, db) or not collect(b, giveB, db, da) then
		return nil
	end
	local left = Inventory.apply(a, da, c.items, c.slots)
	local right = Inventory.apply(b, db, c.items, c.slots)
	if left and right then
		return left, right
	end
	return nil
end
return Barter
