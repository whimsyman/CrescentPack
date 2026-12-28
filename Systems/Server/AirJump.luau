-- Obby | Track a coyote-time jump, buffered input and a limited number of midair jumps.
-- Use grounded transitions from validated contacts. Send the resulting jump kind to the movement controller and clear buffered input on respawn.
local Guard = require(script.Parent.Guard)
local Jump = {}
function Jump.new(extra, coyote, buffer)
	assert(Guard.integer(extra, 0, 5) and Guard.number(coyote, 0, 0.5) and Guard.number(buffer, 0, 0.5))
	return { extra = extra, coyote = coyote, buffer = buffer, last = 0, air = 0, floor = false, can = false }
end
function Jump.tick(s, t, onGround, press)
	if not Guard.number(t, s.last) then
		return nil
	end
	s.last = t
	if onGround and not s.floor then
		s.air = s.extra
		s.can = true
	end
	s.floor = onGround
	if onGround then
		s.left = t
	end
	if press then
		s.waiting = t + s.buffer
	end
	if not s.waiting or t > s.waiting then
		s.waiting = nil
		return nil
	end
	if s.can and t - s.left <= s.coyote then
		s.can = false
		s.waiting = nil
		return "ground"
	end
	if not onGround and s.air > 0 then
		s.air -= 1
		s.waiting = nil
		return "air"
	end
	return nil
end
return Jump
