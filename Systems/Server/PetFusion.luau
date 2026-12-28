-- Simulation | Combine three matching companions into a higher tier while protecting locked and equipped pets.
-- Pick the output type and unique instance ID on the server. Keep this recipe deterministic and preserve the strongest input level.
local Guard = require(script.Parent.Guard)
local Fusion = {}
function Fusion.plan(owned, ids, equipped, recipes, newId)
	if not Guard.id(newId) or owned[newId] or type(ids) ~= "table" or #ids ~= 3 then
		return nil, "ids"
	end
	local used = {}
	local level = 1
	local species
	for i = 1, 3 do
		local id = ids[i]
		local p = Guard.id(id) and owned[id]
		if not p or used[id] or p.locked or equipped[id] or not Guard.integer(p.level, 1, 10000) then
			return nil, "unavailable"
		end
		if species and species ~= p.species then
			return nil, "mismatch"
		end
		if not Guard.id(p.species) then
			return nil, "species"
		end
		species = p.species
		used[id] = true
		level = math.max(level, p.level)
	end
	local def = recipes[species]
	if not def then
		return nil, "max"
	end
	local n = table.clone(owned)
	for id in used do
		n[id] = nil
	end
	n[newId] = { species = def.result, level = level, bonus = def.bonus }
	return n
end
return Fusion
