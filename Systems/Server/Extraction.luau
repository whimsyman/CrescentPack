-- Co-op | Validate a timed evacuation, reset on interruption and reject stale completion attempts.
-- Make one gate per round. Start with an authenticated user ID. Feed trusted proximity, survival and contention checks each sample. Capture cargo and pay exactly once when the call returns escaped. Retain completed IDs to the end of the round.
local G = require(script.Parent.Guard)
local M = {}
function M.new(duration, gap, limit)
	assert(G.number(duration, 0.1, 600) and G.number(gap, 0.01, 5) and G.integer(limit, 1, 500))
	local api = {}
	local users, count, serial = {}, 0, 0
	function api:begin(user, now)
		if not G.integer(user, 1, 9007199254740991) or not G.number(now, 0, 1e12) then
			return nil
		end
		local row = users[user]
		if row and (row.done or row.ticket or now < row.last) then
			return nil
		end
		if not row then
			if count >= limit then
				return nil
			end
			row = {}
			users[user] = row
			count += 1
		end
		serial += 1
		row.ticket, row.since, row.last = serial, nil, now
		return serial
	end
	function api:sample(user, ticket, now, inZone, alive, contested)
		local row = users[user]
		if not row or not ticket or row.ticket ~= ticket or not G.number(now, row.last, 1e12) then
			return nil
		end
		if now - row.last > gap then
			row.since = nil
		end
		row.last = now
		if alive ~= true or inZone ~= true then
			row.ticket = nil
			row.since = nil
			return "aborted", 0
		end
		if contested ~= false then
			row.since = nil
			return "blocked", 0
		end
		if not row.since then
			row.since = now
		end
		local amount = (now - row.since) / duration
		if amount >= 1 then
			row.ticket, row.done = nil, true
			return "escaped", 1
		end
		return "holding", amount
	end
	function api:leave(user)
		local row = users[user]
		if row and not row.done then
			users[user] = nil
			count -= 1
			return true
		end
		return false
	end
	return api
end
return M
