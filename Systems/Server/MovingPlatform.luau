-- Obby | Interpolate a shared shuttle with endpoint pauses from one server timeline.
-- Use the same epoch, travel time and stop duration on both sides. Validate landings against the server position.
local Guard = require(script.Parent.Guard)
local Shuttle = {}
function Shuttle.phase(t, travel, pause)
	if not Guard.number(t, 0) or not Guard.number(travel, 0.05, 3600) or not Guard.number(pause, 0, 3600) then
		return nil
	end
	local half = travel + pause
	local localTime = t % (half * 2)
	local back = localTime >= half
	local x = math.clamp((localTime % half) / travel, 0, 1)
	local u = x * x * (3 - 2 * x)
	local v = 6 * x * (1 - x) / travel
	return if back then 1 - u else u, if back then -v else v
end
function Shuttle.sample(a, b, t, travel, pause)
	local u, v = Shuttle.phase(t, travel, pause)
	if not u then
		return nil
	end
	local pos, vel = {}, {}
	for j = 1, 3 do
		pos[j] = a[j] + (b[j] - a[j]) * u
		vel[j] = (b[j] - a[j]) * v
	end
	return pos, vel
end
return Shuttle
