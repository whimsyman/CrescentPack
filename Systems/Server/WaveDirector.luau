-- Tower defense | Schedule waves by elapsed time with live-enemy caps, catch-up limits and intermissions.
-- Spawn only the returned count and report the actual live enemy total next tick. A cleared wave waits for stragglers.
local Guard = require(script.Parent.Guard)
local Waves = {}
function Waves.new(rows, cap, rest)
	assert(Guard.integer(cap, 1) and Guard.number(rest, 0))
	for _, row in rows do
		assert(Guard.integer(row.count, 1) and Guard.number(row.interval, 0.01))
	end
	local w = { index = 1, sent = 0, next = 0 }
	function w:step(now, alive)
		assert(Guard.integer(alive, 0) and Guard.number(now, 0))
		local row = rows[self.index]
		if not row then
			return "complete", 0
		end
		if self.sent == row.count then
			if alive > 0 then
				return "clear", 0
			end
			self.index += 1
			self.sent = 0
			self.next = now + rest
			return if self.index > #rows then "complete" else "rest", 0
		end
		if now < self.next or alive >= cap then
			return "wait", 0
		end
		if self.sent == 0 then
			self.next = now
		end
		local n = math.min(8, cap - alive, row.count - self.sent, math.floor((now - self.next) / row.interval) + 1)
		self.sent += n
		self.next += row.interval * n
		return row.enemy, n
	end
	return w
end
return Waves
