-- Simulation | Equip a limited set of unique companions and aggregate their capped item bonuses.
-- Look up pet instances by server-issued IDs. Revalidate slots when trading or replacing pets.
local Guard = require(script.Parent.Guard)
local Pets = {}
function Pets.select(owned, ids, slots, cap)
	if not Guard.integer(slots, 0, 100) or #ids > slots then
		return nil
	end
	local equipped = {}
	local sum = 0
	for _, id in ids do
		local pet = owned[id]
		if not pet or equipped[id] or not Guard.number(pet.bonus, 0, 1e6) then
			return nil
		end
		equipped[id] = true
		sum += pet.bonus
	end
	return equipped, 1 + math.min(cap, sum)
end
return Pets
