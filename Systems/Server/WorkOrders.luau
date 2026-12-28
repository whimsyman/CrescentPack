-- Roleplay | Run timed job orders with server-assigned stations, sequential steps and quality bonuses.
-- Resolve station proximity on the server. Assign a single order per worker and grant the completion once using a durable job ID.
local G = require(script.Parent.Guard)
local Job = {}
function Job.start(worker, now, window, steps)
	assert(G.integer(worker, 1) and G.number(now, 0) and G.number(window, 0.01, 3600) and #steps >= 1 and #steps <= 64)
	local plan = {}
	for _, entry in steps do
		assert(G.id(entry.station) and G.number(entry.time, 0, window))
		table.insert(plan, table.clone(entry))
	end
	local due = now + window
	local index, started = 1, nil
	local job = {}
	function job:begin(id, station, t)
		if
			id ~= worker
			or started
			or not plan[index]
			or station ~= plan[index].station
			or not G.number(t, now, due)
		then
			return false
		end
		now = t
		started = t
		return true
	end
	function job:finish(id, station, t, near)
		if id ~= worker or not started or station ~= plan[index].station or not G.number(t, now, due) then
			return nil
		end
		now = t
		if near ~= true then
			started = nil
			return nil, "left"
		end
		if t - started < plan[index].time then
			return nil, "early"
		end
		started = nil
		index += 1
		if not plan[index] then
			return { done = true, bonus = math.floor(100 * (due - t) / window) }
		end
		return { done = false, station = plan[index].station }
	end
	return job
end
return Job
