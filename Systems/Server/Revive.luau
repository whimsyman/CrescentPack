-- Combat | Track a downed player, an exclusive teammate rescue and the bleed-out deadline.
-- Validate proximity, team, line of sight and ongoing movement on the server. Tick even if a rescuer disconnects. A tie at the bleed-out deadline loses.
local G = require(script.Parent.Guard)
local R = {}
function R.down(victim, now, bleed, hold)
	assert(victim ~= nil and G.number(now, 0) and G.number(bleed, 0.01, 3600) and G.number(hold, 0.01, bleed))
	local expires = now + bleed
	local owner, finish, last, state = nil, nil, now, "down"
	local rescue = {}
	function rescue:tick(t, valid)
		if not G.number(t, last) then
			return nil, "clock"
		end
		last = t
		if state ~= "down" then
			return state
		end
		if t >= expires then
			state = "out"
			owner = nil
			finish = nil
		elseif owner ~= nil then
			if valid ~= true then
				owner = nil
				finish = nil
			elseif t >= finish then
				state = "revived"
				return state, owner
			end
		end
		return state
	end
	function rescue:start(who, t)
		if state ~= "down" or owner ~= nil or who == victim or who == nil or not G.number(t, last) or t >= expires then
			return false
		end
		last = t
		owner = who
		finish = t + hold
		return true, finish
	end
	function rescue:cancel(who)
		if state ~= "down" or who == nil or owner ~= who then
			return false
		end
		owner = nil
		finish = nil
		return true
	end
	return rescue
end
return R
