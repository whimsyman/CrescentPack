-- Progression | Carry XP through multiple level-ups using a cost curve and a level cap.
-- Pass a server-owned array of costs. Return the number of level changes so the caller can grant one-time rewards.
local Guard = require(script.Parent.Guard)
local XP = {}
function XP.award(state, points, costs)
	if not Guard.integer(points, 1, 1000000000) then
		return nil
	end
	local old = state.level or 1
	local level = old
	local xp = (state.xp or 0) + points
	while level <= #costs do
		local cost = costs[level]
		assert(Guard.integer(cost, 1))
		if xp < cost then
			break
		end
		xp -= cost
		level += 1
	end
	local n = table.clone(state)
	n.level = level
	n.xp = if level > #costs then 0 else xp
	return n, level - old
end
return XP
