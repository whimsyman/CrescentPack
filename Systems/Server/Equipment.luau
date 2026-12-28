-- RPG | Equip owned gear into compatible slots and total its stat modifiers.
-- Recompute stats from the trusted item definitions when the bag changes. Reject duplicate gear across slots.
local Equipment = {}
function Equipment.equip(p, defs, slot, id)
	if id and (not defs[id] or defs[id].slot ~= slot or ((p.bag or {})[id] or 0) < 1) then
		return nil
	end
	local n = table.clone(p)
	n.gear = table.clone(p.gear or {})
	n.gear[slot] = id
	return n
end
function Equipment.stats(p, defs)
	local sum = {}
	for slot, id in p.gear or {} do
		local def = defs[id]
		if def and def.slot == slot and ((p.bag or {})[id] or 0) > 0 then
			for k, v in def.bonus do
				sum[k] = (sum[k] or 0) + v
			end
		end
	end
	return sum
end
return Equipment
