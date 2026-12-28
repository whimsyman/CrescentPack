-- Racing | Detect forward crossings of a finite gate even when a kart moves past it between updates.
-- Transform two server snapshots into gate coordinates. Positive Z is the entry side. Combine with RaceTimer to enforce gate order and minimum times.
local Guard = require(script.Parent.Guard)
local Gate = {}
function Gate.hit(a, b, width, height, maxStep)
	if
		not Guard.number(width, 0.1, 2048)
		or not Guard.number(height, 0.1, 2048)
		or not Guard.number(maxStep, 0.1, 4096)
	then
		return false
	end
	local d2 = 0
	for i = 1, 3 do
		if not Guard.number(a[i], -1e6, 1e6) or not Guard.number(b[i], -1e6, 1e6) then
			return false
		end
		d2 += (b[i] - a[i]) ^ 2
	end
	if a[3] <= 0 or b[3] > 0 or d2 > maxStep ^ 2 then
		return false
	end
	local t = a[3] / (a[3] - b[3])
	local x = a[1] + t * (b[1] - a[1])
	local y = a[2] + t * (b[2] - a[2])
	return math.abs(x) <= width / 2 and math.abs(y) <= height / 2, t
end
return Gate
