-- Economy | Build a probability table and sample it once with a server roll.
-- Use the same weights for display and selection. Pass a uniform value in [0,1) from a server RNG after applying policy checks.
local Guard = require(script.Parent.Guard)
local Loot = {}
function Loot.odds(entries)
	local total = 0
	local seen = {}
	for _, row in entries do
		if not Guard.id(row.id) or seen[row.id] or not Guard.number(row.weight, 0.00001, 100000000) then
			return nil
		end
		seen[row.id] = true
		total += row.weight
	end
	if total == 0 then
		return nil
	end
	local result = {}
	for _, row in entries do
		table.insert(result, { id = row.id, chance = row.weight / total })
	end
	return result
end
function Loot.draw(entries, roll)
	if not Guard.number(roll, 0, 1) or roll == 1 then
		return nil
	end
	local odds = Loot.odds(entries)
	if not odds then
		return nil
	end
	local sum = 0
	for _, row in odds do
		sum += row.chance
		if roll < sum then
			return row.id
		end
	end
	return odds[#odds].id
end
return Loot
