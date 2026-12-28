-- Tower defense | Select first, last, nearest or strongest enemies inside tower range.
-- Use server path progress and squared horizontal distances. Filter blocked shots and invisible targets before ranking.
local Guard = require(script.Parent.Guard)
local Target = {}
function Target.pick(enemies, x, z, radius, mode)
	if not Guard.number(radius, 0) or not table.find({ "first", "last", "strong", "near" }, mode) then
		return nil
	end
	local best, score = nil, -math.huge
	for _, e in enemies do
		local d = (e.x - x) ^ 2 + (e.z - z) ^ 2
		if e.hp > 0 and d <= radius ^ 2 and not e.hidden then
			local n = if mode == "near"
				then -d
				elseif mode == "strong" then e.hp
				elseif mode == "last" then -e.progress
				else e.progress
			if n > score or (n == score and best and e.id < best.id) then
				best = e
				score = n
			end
		end
	end
	return best
end
return Target
