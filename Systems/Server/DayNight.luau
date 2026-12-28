-- World | Derive game hour, day index and daylight intensity from an epoch and cycle length.
-- Drive client lighting from a shared start time. Use day index for game events and real UTC for calendar claims.
local Guard = require(script.Parent.Guard)
local Clock = {}
function Clock.read(now, epoch, length, startHour)
	assert(Guard.number(length, 1) and Guard.number(startHour, 0, 24))
	local days = (now - epoch) / length + startHour / 24
	local hour = days % 1 * 24
	local light = math.max(0, math.sin((hour - 6) * math.pi / 12))
	return { hour = hour, day = math.floor(days), light = light, night = hour < 6 or hour >= 18 }
end
return Clock
