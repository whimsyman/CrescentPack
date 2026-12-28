-- Tower defense | Run bounded server volleys with independent cooldowns and fresh target selection after each hit.
-- Pass a stable array of server towers and a bounded enemy list. Optional sight checks must not yield. Commit returned enemies before sending the visual shot list.
local Pick = require(script.Parent.TowerTarget)
local Damage = require(script.Parent.Damage)
local G = require(script.Parent.Guard)
local Battery = {}
function Battery.tick(towers, enemies, now, visible)
	assert(G.number(now) and #towers <= 512 and #enemies <= 1024)
	local state = table.clone(towers)
	local targets = table.clone(enemies)
	local events = {}
	for i, t in ipairs(towers) do
		if
			not t.sold
			and now >= (t.nextAt or 0)
			and G.number(t.period, 0.01, 3600)
			and G.number(t.power, 0.001, 1e8)
		then
			local candidates = {}
			for _, e in ipairs(targets) do
				if
					not e.hidden
					and e.hp > 0
					and (e.immuneUntil or 0) <= now
					and (e.x - t.x) ^ 2 + (e.z - t.z) ^ 2 <= t.range ^ 2
					and (not visible or visible(t, e))
				then
					table.insert(candidates, e)
				end
			end
			local hit = Pick.pick(candidates, t.x, t.z, t.range, t.mode)
			if hit then
				local nextEnemy, report = Damage.resolve(hit, t.power, now)
				if nextEnemy then
					targets[table.find(targets, hit)] = nextEnemy
					state[i] = table.clone(t)
					state[i].nextAt = now + t.period
					table.insert(
						events,
						{ source = t.id, target = hit.id, lost = report.lost, knockout = report.knockout }
					)
				end
			end
		end
	end
	return state, targets, events
end
return Battery
