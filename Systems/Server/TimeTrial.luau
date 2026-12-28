-- Racing | Keep personal best runs with bounded ghost samples and interpolate playback.
-- Sample server positions at consistent intervals. Exclude paused time and reject invalid runs before replacing the saved replay.
local Guard = require(script.Parent.Guard)
local Trial = {}
function Trial.record(track, t, x, y, z)
	if
		#track >= 4096
		or not Guard.number(t, 0)
		or not Guard.number(x)
		or not Guard.number(y)
		or not Guard.number(z)
	then
		return false
	end
	if #track > 0 and t <= track[#track][1] then
		return false
	end
	table.insert(track, { t, x, y, z })
	return true
end
function Trial.sample(track, t)
	if #track == 0 or not Guard.number(t) then
		return nil
	end
	local l, r = 1, #track
	while l < r do
		local m = math.floor((l + r) / 2)
		if track[m][1] < t then
			l = m + 1
		else
			r = m
		end
	end
	local a, b = track[math.max(l - 1, 1)], track[l]
	local f = if a == b then 0 else math.clamp((t - a[1]) / (b[1] - a[1]), 0, 1)
	local point = {}
	for i = 2, 4 do
		point[i - 1] = a[i] + (b[i] - a[i]) * f
	end
	return point
end
function Trial.best(old, track)
	if #track < 2 or (old and old[#old][1] <= track[#track][1]) then
		return old
	end
	return table.clone(track)
end
return Trial
