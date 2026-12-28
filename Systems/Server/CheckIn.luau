-- Roleplay | Book time slots without overlapping reservations, with cancellation and cleanup.
-- Use server time and verified customer IDs. Reserve first, then release on payment failure.
local Guard = require(script.Parent.Guard)
local Booking = {}
function Booking.new()
	local slots = {}
	local api = {}
	function api:book(resource, user, from, untilTime)
		if
			not Guard.id(resource)
			or not Guard.integer(user, 1)
			or not Guard.number(from, 0)
			or not Guard.number(untilTime, from)
			or untilTime == from
		then
			return false
		end
		local rows = slots[resource] or {}
		for _, s in rows do
			if from < s[2] and untilTime > s[1] then
				return false
			end
		end
		table.insert(rows, { from, untilTime, user })
		slots[resource] = rows
		return true
	end
	function api:cancel(resource, user, from)
		local rows = slots[resource]
		if rows then
			for i, s in rows do
				if user == s[3] and s[1] == from then
					table.remove(rows, i)
					return true
				end
			end
		end
		return false
	end
	function api:expire(now)
		for key, rows in slots do
			for i = #rows, 1, -1 do
				if rows[i][2] <= now then
					table.remove(rows, i)
				end
			end
			if #rows == 0 then
				slots[key] = nil
			end
		end
	end
	return api
end
return Booking
