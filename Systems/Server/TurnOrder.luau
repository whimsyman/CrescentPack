-- Strategy | Advance a turn roster with timeouts, disconnects and stale-turn rejection.
-- Broadcast the current turn number with each prompt. Require a matching player and turn before accepting a command.
local Guard = require(script.Parent.Guard)
local Turns = {}
function Turns.new(roster, now, duration)
	assert(#roster > 0 and Guard.number(duration, 0.01))
	local ids = table.clone(roster)
	local t = { number = 1, index = 1, deadline = now + duration }
	function t:active()
		return ids[self.index]
	end
	function t:advance(user, turn, time)
		if #ids == 0 or self:active() ~= user or self.number ~= turn or time >= self.deadline then
			return false
		end
		self.index = self.index % #ids + 1
		self.number += 1
		self.deadline = time + duration
		return true
	end
	function t:tick(time)
		if #ids == 0 or time < self.deadline then
			return false
		end
		self.index = self.index % #ids + 1
		self.number += 1
		self.deadline = time + duration
		return true
	end
	function t:leave(user, time)
		local i = table.find(ids, user)
		if not i then
			return false
		end
		table.remove(ids, i)
		if i < self.index then
			self.index -= 1
		elseif i == self.index then
			self.number += 1
			self.deadline = time + duration
		end
		if self.index > #ids then
			self.index = 1
		end
		return true
	end
	return t
end
return Turns
