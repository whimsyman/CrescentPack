-- Feedback | Dispatch named cue markers once in order, including equal timestamps, missed frames and late joins.
-- Build a fresh clock for one play. Feed authoritative elapsed seconds, drop obsolete transients with maxLate and reconstruct sustained effects from their returned age. Cancel playback when the actor disappears.
local G = require(script.Parent.Guard)
local M = {}
function M.new(markers, maxLate)
	assert(type(markers) == "table" and #markers <= 256 and G.number(maxLate, 0, 600))
	local queue = {}
	for index = 1, #markers do
		local m = markers[index]
		assert(type(m) == "table" and G.number(m.at, 0, 3600) and G.id(m.id) and G.number(m.hold or 0, 0, 600))
		queue[index] = { at = m.at, id = m.id, hold = m.hold or 0, index = index }
	end
	table.sort(queue, function(a, b)
		if a.at == b.at then
			return a.index < b.index
		end
		return a.at < b.at
	end)
	local cursor, last, canceled = 1, 0, false
	local api = {}
	function api:advance(elapsed)
		if canceled or not G.number(elapsed, last) then
			return nil
		end
		last = elapsed
		local out = {}
		while queue[cursor] and queue[cursor].at <= elapsed do
			local m = queue[cursor]
			cursor += 1
			local age = elapsed - m.at
			if (m.hold == 0 and age <= maxLate) or (m.hold > 0 and age < m.hold) then
				table.insert(out, { id = m.id, index = m.index, age = age, remaining = math.max(0, m.hold - age) })
			end
		end
		return out
	end
	function api:cancel()
		canceled = true
	end
	function api:exhausted()
		return canceled or cursor > #queue
	end
	return api
end
return M
