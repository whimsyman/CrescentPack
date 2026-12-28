-- Combat | Validate attack sequences and apply buffered follow-up windows and recovery.
-- Advance only for accepted server actions. Store one chain state per character and clear on respawn.
local Guard = require(script.Parent.Guard)
local Combo = {}
function Combo.hit(state, steps, action, now)
	if #steps == 0 or not Guard.number(now, state.ready or 0) then
		return nil
	end
	local i = if now <= (state.expires or -1) then (state.index or 0) % #steps + 1 else 1
	local row = steps[i]
	if action ~= row.id then
		return nil
	end
	state.index = i
	state.ready = now + row.recovery
	state.expires = state.ready + row.window
	return i, row.power
end
return Combo
