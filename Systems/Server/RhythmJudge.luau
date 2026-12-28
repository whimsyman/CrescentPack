-- Rhythm | Assign input to the nearest unclaimed timing window and count expired notes.
-- Use a server song clock and a bounded offset measured by the server. Never accept a client-provided grade.
local Guard = require(script.Parent.Guard)
local Judge = {}
function Judge.new(times, perfect, good)
	assert(Guard.number(perfect, 0) and Guard.number(good, perfect))
	for i = 2, #times do
		assert(times[i] >= times[i - 1])
	end
	local index = 1
	local claimed = {}
	local api = {}
	function api:expire(t)
		local missed = 0
		while times[index] and t > times[index] + good do
			if not claimed[index] then
				missed += 1
			end
			index += 1
		end
		return missed
	end
	function api:hit(t)
		if not Guard.number(t) then
			return nil
		end
		local best, distance = nil, math.huge
		for i = index, #times do
			if times[i] > t + good then
				break
			end
			local d = math.abs(times[i] - t)
			if not claimed[i] and d <= good and d < distance then
				best = i
				distance = d
			end
		end
		if not best then
			return nil
		end
		claimed[best] = true
		return if distance <= perfect then "perfect" else "good", best
	end
	return api
end
return Judge
