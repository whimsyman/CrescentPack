-- Survival | Deplete mining or harvesting nodes with timed regeneration and a final break reward.
-- Validate reach and tool tier first. One server instance owns each node and reports its actual yield.
local Guard = require(script.Parent.Guard)
local Node = {}
function Node.new(cap, delay)
	assert(Guard.integer(cap, 1) and Guard.number(delay, 0.001))
	local n = { remaining = cap }
	function n:hit(power, now)
		if not Guard.integer(power, 1) or not Guard.number(now) then
			return 0
		end
		if self.next then
			if now < self.next then
				return 0
			end
			self.remaining = cap
			self.next = nil
		end
		local got = math.min(self.remaining, power)
		self.remaining -= got
		if self.remaining == 0 then
			self.next = now + delay
		end
		return got, self.remaining == 0
	end
	return n
end
return Node
