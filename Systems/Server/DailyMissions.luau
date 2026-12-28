-- Progression | Rotate a daily objective list at a configurable reset hour and settle all matching quest steps atomically.
-- Assign one monotonic revision per accepted server event. Persist it with the rewards. Use a stable schedule and a separate namespace from permanent quests.
local G = require(script.Parent.Guard)
local Quests = require(script.Parent.Quests)
local Daily = {}
function Daily.list(c, now)
	if not G.integer(now, 0, 1e12) or #c.schedule == 0 or not G.integer(c.resetHour, 0, 23) then
		return nil
	end
	local day = math.floor((now - 3600 * c.resetHour) / 86400)
	return c.schedule[day % #c.schedule + 1], day
end
function Daily.apply(p, c, now, revision, event, amount)
	local list, day = Daily.list(c, now)
	if
		not list
		or not G.integer(revision, 1, 1e12)
		or revision ~= (p.dailyRevision or 0) + 1
		or not G.id(event)
		or not G.integer(amount, 1, 1e6)
		or (p.missionDay and day < p.missionDay)
	then
		return nil, "event"
	end
	local staged = table.clone(p)
	staged.quests = if day == p.missionDay then p.missions or {} else {}
	local done, seen = {}, {}
	local matched = false
	for _, id in ipairs(list) do
		if seen[id] or not c.quests[id] then
			return nil, "schedule"
		end
		seen[id] = true
		local nextProfile, completed = Quests.advance(staged, c, id, event, amount)
		if nextProfile then
			staged = nextProfile
			matched = true
			if completed then
				table.insert(done, id)
			end
		elseif completed then
			return nil, completed
		end
	end
	if not matched then
		return nil, "inactive"
	end
	staged.missions = staged.quests
	staged.quests = p.quests
	staged.missionDay = day
	staged.dailyRevision = revision
	return staged, done
end
return Daily
