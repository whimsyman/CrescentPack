-- Progression | Track ordered objectives, cap progress and settle the last reward once.
-- Send progress from trusted server events. A quest can require several kinds of actions in a specific order.
local Guard = require(script.Parent.Guard)
local Rewards = require(script.Parent.Rewards)
local Quests = {}
function Quests.advance(p, c, id, event, amount)
	local q = c.quests[id]
	if not q or not Guard.integer(amount, 1) then
		return nil
	end
	local old = (p.quests or {})[id] or { index = 1, count = 0 }
	local task = q.steps[old.index]
	if not task or event ~= task.event then
		return nil
	end
	local row = { index = old.index, count = math.min(task.goal, old.count + amount) }
	if row.count == task.goal then
		row.count = 0
		row.index += 1
	end
	local done = row.index > #q.steps
	local result = if done then Rewards.apply(p, q.reward, c) else table.clone(p)
	if not result then
		return nil, "capacity"
	end
	result.quests = table.clone(p.quests or {})
	result.quests[id] = row
	return result, done
end
return Quests
