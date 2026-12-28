-- Simulation | Reserve incubation slots, cap time skips and collect a finished companion once.
-- Commit the cost and selected outcome with the start. Keep the result on the server until the timer expires.
local Guard = require(script.Parent.Guard)
local Inc = {}
function Inc.start(slots, max, slot, egg, output, now, seconds)
	if
		not Guard.integer(slot, 1, max)
		or slots[slot]
		or not Guard.id(egg)
		or not Guard.id(output)
		or not Guard.number(now, 0)
		or not Guard.number(seconds, 1, 2.7e6)
	then
		return nil
	end
	local n = table.clone(slots)
	n[slot] = { egg = egg, result = output, start = now, ready = now + seconds }
	return n
end
function Inc.speed(slots, slot, now, seconds)
	local row = slots[slot]
	if
		not row
		or not Guard.number(now, row.start, row.ready)
		or now == row.ready
		or not Guard.number(seconds, 1, 86400)
	then
		return nil
	end
	local n = table.clone(slots)
	n[slot] = table.clone(row)
	n[slot].ready = math.max(now, row.ready - seconds)
	return n
end
function Inc.collect(slots, slot, now)
	local row = slots[slot]
	if not row or not Guard.number(now, row.ready) then
		return nil
	end
	local n = table.clone(slots)
	n[slot] = nil
	return n, row.result
end
return Inc
