-- World | Run a timed tram along a 3D guide cable with endpoint boarding windows and direction-aware cabin speed.
-- Build one clock with an authoritative departure epoch. Treat the returned position, direction, speed and station as a pose request. Check the player's actual station, cabin capacity and server time before boarding.
local G = require(script.Parent.Guard)
local Guide = require(script.Parent.TrailGuide)
local Shuttle = require(script.Parent.MovingPlatform)
local M = {}
function M.new(nodes, epoch, travel, pause)
	assert(G.number(epoch, 0, 1e12) and G.number(travel, 0.05, 3600) and G.number(pause, 0.01, 3600))
	local guide = Guide.new(nodes)
	local length = guide:length()
	local half = travel + pause
	local api = {}
	function api:pose(now)
		if not G.number(now, epoch, 1e12) then
			return nil
		end
		local elapsed = now - epoch
		local progress, velocity = Shuttle.phase(elapsed, travel, pause)
		local pos, forward = guide:at(progress * length)
		local leg = math.floor(elapsed / half)
		local station = nil
		local localTime = elapsed % half
		if localTime >= travel then
			station = if leg % 2 == 0 then "B" else "A"
		end
		return {
			position = pos,
			tangent = forward,
			speed = velocity * length,
			progress = progress,
			leg = leg,
			station = station,
			departAt = epoch + (leg + 1) * half,
		}
	end
	function api:canBoard(now, station, leg, minTime)
		local pose = self:pose(now)
		return pose ~= nil
			and pose.station ~= nil
			and pose.station == station
			and pose.leg == leg
			and G.number(minTime, 0, pause)
			and pose.departAt - now >= minTime
	end
	return api
end
return M
