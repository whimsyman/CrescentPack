-- Combat | Emit each crossed boss-health threshold, even when one hit skips a phase.
-- Declare descending fractions. Trigger phase effects from the emitted list once and reset only on a fresh boss.
local Guard = require(script.Parent.Guard)
local Phases = {}
function Phases.new(maxHP, thresholds)
	assert(Guard.number(maxHP, 1))
	local last = 1
	for _, row in thresholds do
		assert(Guard.number(row.at, 0) and row.at < last)
		last = row.at
	end
	local i = 1
	return function(hp)
		assert(Guard.number(hp, 0, maxHP))
		local out = {}
		while thresholds[i] and hp <= maxHP * thresholds[i].at do
			table.insert(out, thresholds[i].id)
			i += 1
		end
		return out
	end
end
return Phases
