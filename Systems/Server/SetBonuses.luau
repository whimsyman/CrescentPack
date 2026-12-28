-- RPG | Count distinct equipped items and activate every reached set threshold.
-- Calculate on the server after equipping, trading or consuming an item. Only owned gear in the matching slot contributes.
local Equipment = require(script.Parent.Equipment)
local Bonuses = {}
function Bonuses.resolve(profile, items, sets)
	local totals = Equipment.stats(profile, items)
	local counts = {}
	for slot, id in profile.gear or {} do
		local item = items[id]
		if item and item.slot == slot and sets[item.set] and (profile.bag[id] or 0) > 0 then
			counts[item.set] = (counts[item.set] or 0) + 1
		end
	end
	local active = {}
	for name, n in counts do
		for at, stats in sets[name] do
			if at <= n then
				table.insert(active, name .. "/" .. at)
				for key, v in stats do
					totals[key] = (totals[key] or 0) + v
				end
			end
		end
	end
	table.sort(active)
	return totals, active
end
return Bonuses
