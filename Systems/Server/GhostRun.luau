-- Racing | Record a bounded server replay with position interpolation, short-arc steering and discontinuity checks.
-- Sample validated vehicle positions and yaw in degrees at a fixed cadence. Discard a replay on respawn or an invalid sample. Replay against elapsed seconds locally. RaceGate and KartSession still decide the official result.
local G = require(script.Parent.Guard)
local M = {}
function M.new(cap, maxSpeed, maxGap)
	assert(G.integer(cap, 2, 24000) and G.number(maxSpeed, 1, 3000) and G.number(maxGap, 0.01, 5))
	local samples = {}
	local sealed = false
	local api = {}
	function api:record(t, x, y, z, yaw)
		if sealed or #samples >= cap then
			return false, "closed"
		end
		if
			not G.number(t, 0, 86400)
			or not G.number(yaw, -1e6, 1e6)
			or not G.number(x, -1e6, 1e6)
			or not G.number(y, -1e6, 1e6)
			or not G.number(z, -1e6, 1e6)
		then
			return false, "sample"
		end
		local old = samples[#samples]
		if old then
			local dt = t - old.t
			if dt <= 0 or dt > maxGap then
				return false, "interval"
			end
			if (x - old.x) ^ 2 + (y - old.y) ^ 2 + (z - old.z) ^ 2 > (dt * maxSpeed) ^ 2 then
				return false, "speed"
			end
		elseif t ~= 0 then
			return false, "origin"
		end
		table.insert(samples, { t = t, x = x, y = y, z = z, yaw = yaw % 360 })
		return true
	end
	function api:finish()
		if #samples < 2 or sealed then
			return nil
		end
		sealed = true
		local duration = samples[#samples].t
		local function replay(t)
			if not G.number(t, 0, duration) then
				return nil
			end
			local lo, hi = 2, #samples
			while lo < hi do
				local m = math.floor((lo + hi) / 2)
				if samples[m].t < t then
					lo = m + 1
				else
					hi = m
				end
			end
			local a, b = samples[lo - 1], samples[lo]
			local f = (t - a.t) / (b.t - a.t)
			local yaw = (b.yaw - a.yaw + 180) % 360 - 180
			return { x = a.x + f * (b.x - a.x), y = a.y + f * (b.y - a.y), z = a.z + f * (b.z - a.z), yaw = (
				a.yaw + f * yaw
			) % 360 }
		end
		return replay, duration
	end
	return api
end
return M
