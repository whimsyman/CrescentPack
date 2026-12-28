-- NPC | Advance an NPC through a looping or reversing route with waypoint dwell times and stale-path rejection.
-- Pass a dense array of trusted waypoint IDs. Associate each path computation with its revision and ignore a result if a chase or repath invalidated it.
local G = require(script.Parent.Guard)
local P = {}
function P.new(waypoints, reverse, waitTime)
	assert(type(waypoints) == "table" and #waypoints >= 2 and #waypoints <= 256 and G.number(waitTime, 0, 300))
	local points = table.clone(waypoints)
	local i, dir, version, due, travel, last = 1, 1, 0, 0, false, 0
	local route = {}
	function route:next(now)
		if travel or not G.number(now, math.max(due, last)) then
			return nil
		end
		travel = true
		last = now
		version += 1
		return points[i], version
	end
	function route:finish(ticket, now, reached)
		if not travel or version ~= ticket or not G.number(now, last) then
			return false
		end
		travel = false
		last = now
		due = now + waitTime
		if reached == true then
			if reverse and (i == #points or i == 1 and dir == -1) then
				dir = -dir
			end
			i += dir
			if i > #points then
				i = 1
			end
		end
		return true
	end
	function route:interrupt()
		travel = false
		version += 1
	end
	return route
end
return P
