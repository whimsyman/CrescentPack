-- World | Choose compatible modular rooms by socket, weight, budget and repeat distance.
-- Use a sorted server-authored list for seeded generation. Check bounds and occupancy before committing the proposed room.
local Guard = require(script.Parent.Guard)
local Bag = {}
function Bag.choose(defs, need, remaining, recent, roll)
	if not Guard.number(roll, 0, 1) or roll == 1 or not Guard.integer(remaining, 0) then
		return nil
	end
	local total = 0
	local options = {}
	for _, row in defs do
		if row.entry ~= need or row.cost > remaining or table.find(recent, row.id) then
			continue
		end
		assert(Guard.number(row.weight, 0.001, 1e6) and Guard.integer(row.cost, 1))
		total += row.weight
		table.insert(options, { endAt = total, row = row })
	end
	for _, o in options do
		if roll * total < o.endAt then
			return o.row, remaining - o.row.cost
		end
	end
	return nil, "no fit"
end
return Bag
