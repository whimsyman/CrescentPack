-- World | Pick a free spawn far from opponents, danger sightlines and recent use.
-- Send server-measured distances and visibility. Reserve the chosen pad before the next decision.
local Guard = require(script.Parent.Guard)
local Director = {}
function Director.pick(pads, now, radius, cooldown)
	if not Guard.number(now, 0) or not Guard.number(radius, 0) or not Guard.number(cooldown, 0) then
		return nil
	end
	local best, score = nil, -math.huge
	for _, p in pads do
		if p.blocked or not Guard.number(p.nearest, radius) or (p.used and p.used + cooldown > now) then
			continue
		end
		local age = if p.used then math.min(now - p.used, 30) else 30
		local value = math.min(p.nearest, 220) + age * 0.5 - (if p.visible then 110 else 0)
		if value > score then
			best = p
			score = value
		end
	end
	if not best then
		return nil
	end
	return best.id, score
end
return Director
