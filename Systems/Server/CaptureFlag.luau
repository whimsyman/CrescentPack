-- Competition | Coordinate pickup, carrier drops, automatic returns and home-base capture rules.
-- Call only after server proximity checks. Drop the flag on death or disconnect and tick the return timer independently.
local Flag = {}
function Flag.new(owner)
	return { owner = owner, state = "home" }
end
local function home(f)
	f.state = "home"
	f.user = nil
	f.untilTime = nil
end
function Flag.touch(f, user, team)
	if f.state == "carried" then
		return false
	end
	if f.owner == team then
		if f.state ~= "dropped" then
			return false
		end
		home(f)
		return true
	end
	f.user = user
	f.state = "carried"
	f.untilTime = nil
	return true
end
function Flag.drop(f, user, now, delay)
	if f.state ~= "carried" or user ~= f.user then
		return false
	end
	f.user = nil
	f.state = "dropped"
	f.untilTime = now + delay
	return true
end
function Flag.tick(f, now)
	if f.state == "dropped" and now >= f.untilTime then
		home(f)
		return true
	end
	return false
end
function Flag.score(f, own, user)
	if f.owner == own.owner or own.state ~= "home" or f.state ~= "carried" or f.user ~= user then
		return false
	end
	home(f)
	return true
end
return Flag
