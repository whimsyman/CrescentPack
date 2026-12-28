-- Roleplay | Validate multi-stop deliveries using cargo capacity, delivery windows and server-measured distance.
-- Prepare a trusted manifest after the vehicle spawns. Send the next stop to the driver. Sample distance from the server vehicle position when a delivery is requested.
local G = require(script.Parent.Guard)
local Route = {}
function Route.load(manifest, capacity, start)
	if not G.number(capacity, 0.01, 1e5) or not G.number(start, 0) or #manifest < 1 or #manifest > 100 then
		return nil
	end
	local weight, seen, stops = 0, {}, {}
	for i, s in manifest do
		if
			not G.id(s.id)
			or seen[s.id]
			or not G.number(s.kg, 0.001, capacity)
			or not G.number(s.by, start)
			or not G.integer(s.fee, 0, 1e6)
		then
			return nil
		end
		weight += s.kg
		if weight > capacity then
			return nil, "heavy"
		end
		seen[s.id] = true
		stops[i] = table.clone(s)
	end
	local i = 1
	return function(id, now, distance)
		local stop = stops[i]
		if not stop or stop.id ~= id or not G.number(now, start) or not G.number(distance, 0, 8) then
			return nil, "stop"
		end
		start = now
		i += 1
		weight -= stop.kg
		return {
			earned = now <= stop.by and stop.fee or math.floor(stop.fee * 0.6),
			late = now > stop.by,
			remaining = math.max(0, weight),
			nextId = stops[i] and stops[i].id,
			done = not stops[i],
		}
	end
end
return Route
