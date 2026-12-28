-- Competition | Contest a point, neutralize the previous owner and earn a new capture.
-- Feed the server occupancy counts after validating living players. Multiple teams on the point freeze progress.
local Guard = require(script.Parent.Guard)
local Zone = {}
function Zone.step(zone, counts, dt, seconds)
	assert(Guard.number(dt, 0) and Guard.number(seconds, 0.001))
	local team = nil
	for id, n in counts do
		if n > 0 then
			if team then
				return "contested"
			end
			team = id
		end
	end
	if not team then
		return "empty"
	end
	local progress = zone.progress or 0
	if zone.team and zone.team ~= team then
		zone.progress = math.max(0, progress - dt / seconds)
		if zone.progress == 0 then
			zone.owner = nil
			zone.team = nil
			return "neutral"
		end
		return "losing"
	end
	zone.team = team
	zone.progress = math.min(1, progress + dt / seconds)
	if zone.progress >= 1 and zone.owner ~= team then
		zone.owner = team
		return "captured"
	end
	return "holding"
end
return Zone
