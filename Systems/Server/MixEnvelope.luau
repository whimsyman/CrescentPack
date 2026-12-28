-- Feedback | Smooth the volume of a sound bus around overlapping alerts using a time-based attack and release.
-- Supply linear gains from zero to one. Feed targets on each change and apply value(now) to the original bus level on each frame. Each reason has its own key. Releasing a menu cannot lift an active dialogue duck.
local G = require(script.Parent.Guard)
local M = {}
function M.new(attack, release)
	assert(G.number(attack, 0, 60) and G.number(release, 0, 60))
	local layers = {}
	local from, target, start, duration, last, total = 1, 1, 0, 0, 0, 0
	local bus = {}
	function bus:value(now)
		if not G.number(now, last) then
			return nil
		end
		last = now
		if duration == 0 or now >= start + duration then
			return target
		end
		local t = math.clamp((now - start) / duration, 0, 1)
		return from + (target - from) * t * t * (3 - 2 * t)
	end
	function bus:set(key, gain, now)
		if not G.id(key) or gain ~= nil and not G.number(gain, 0, 1) then
			return false
		end
		if gain ~= nil and layers[key] == nil and total >= 64 then
			return false
		end
		local current = self:value(now)
		if current == nil then
			return false
		end
		if layers[key] == nil and gain ~= nil then
			total += 1
		end
		if layers[key] ~= nil and gain == nil then
			total -= 1
		end
		layers[key] = gain
		local nextGain = 1
		for _, g in layers do
			nextGain = math.min(nextGain, g)
		end
		if nextGain ~= target then
			from, target, start = current, nextGain, now
			duration = if target < from then attack else release
		end
		return true
	end
	return bus
end
return M
