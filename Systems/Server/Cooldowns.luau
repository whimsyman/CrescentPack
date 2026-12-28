-- Combat | Limit ability charges with sequential recovery and an accurate time-to-next-charge.
-- Use one instance per ability with the same monotonic server clock. Forget players on removal.
local Guard = require(script.Parent.Guard)
local C = {}
function C.new(maximum, recharge)
	assert(Guard.integer(maximum, 1) and Guard.number(recharge, 0.001))
	local state = {}
	local api = {}
	function api:spend(id, now)
		if not Guard.number(now) then
			return false
		end
		local b = state[id] or { count = maximum, last = now }
		if now < b.last then
			return false
		end
		local elapsed = math.floor((now - b.last) / recharge)
		b.count = math.min(maximum, b.count + elapsed)
		b.last = if b.count == maximum then now else b.last + elapsed * recharge
		state[id] = b
		if b.count == 0 then
			return false, b.last + recharge - now
		end
		b.count -= 1
		return true, b.count
	end
	function api:forget(id)
		state[id] = nil
	end
	return api
end
return C
