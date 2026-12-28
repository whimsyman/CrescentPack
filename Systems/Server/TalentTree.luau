-- RPG | Spend points on a prerequisite graph with ranked talents and exclusive branches.
-- Version the server talent catalog. Recheck old builds against it during profile migration.
local Guard = require(script.Parent.Guard)
local Tree = {}
function Tree.buy(profile, id, defs)
	local def = Guard.id(id) and defs[id]
	if not def then
		return nil, "talent"
	end
	local learned = profile.talents or {}
	local rank = learned[id] or 0
	if not Guard.integer(rank, 0, #def.costs - 1) then
		return nil, "max"
	end
	local cost = def.costs[rank + 1]
	if not Guard.integer(cost, 0) or not Guard.integer(profile.points, cost) then
		return nil, "points"
	end
	for key, need in def.needs or {} do
		if (learned[key] or 0) < need then
			return nil, "locked"
		end
	end
	if def.branch then
		for key, n in learned do
			if key ~= id and n > 0 and defs[key] and defs[key].branch == def.branch then
				return nil, "exclusive"
			end
		end
	end
	local p = table.clone(profile)
	p.talents = table.clone(learned)
	p.talents[id] = rank + 1
	p.points -= cost
	return p
end
return Tree
