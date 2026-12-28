-- Racing | Interpolate exact gate times between car samples and enforce ordered laps, step bounds and split durations.
-- Supply adjacent server snapshots in the expected gate frame. Reset the sample after teleport or respawn. Check the driver's authority separately.
local Gate = require(script.Parent.RaceGate)
local Timer = require(script.Parent.RaceTimer)
local G = require(script.Parent.Guard)
local Kart = {}
function Kart.new(start, laps, course, maxSpeed, maxInterval)
	assert(G.number(maxSpeed, 1, 4096) and G.number(maxInterval, 0.01, 2))
	local minimum = {}
	for i, g in ipairs(course) do
		assert(G.number(g.minimum, 0) and G.number(g.width, 0.1, 2048) and G.number(g.height, 0.1, 2048))
		minimum[i] = g.minimum
	end
	local race = Timer.start(start, laps, minimum)
	local after = start
	local api = {}
	function api:expected()
		if race.finish then
			return nil
		end
		return race.gate, #race.splits + 1
	end
	function api:cross(gate, from, to, t0, t1)
		if
			race.finish
			or race.gate ~= gate
			or not G.number(t0, after)
			or not G.number(t1, t0)
			or t1 <= t0
			or t1 - t0 > maxInterval
			or type(from) ~= "table"
			or type(to) ~= "table"
		then
			return nil, "sample"
		end
		local g = course[gate]
		local ok, f = Gate.hit(from, to, g.width, g.height, math.min(4096, maxSpeed * (t1 - t0)))
		if not ok then
			return nil, "crossing"
		end
		local at = t0 + f * (t1 - t0)
		if not Timer.cross(race, gate, at) then
			return nil, "split"
		end
		after = t1
		return { gate = gate, time = at, splits = table.clone(race.splits), finish = race.finish }
	end
	return api
end
return Kart
