-- Combat | Resolve one timed melee swing with reach, facing, friendly-fire, obstacle and repeated-contact checks.
-- Supply current server actors with horizontal positions and a server visibility predicate. Use after stamina and cooldown validation. Install accepted target state immediately.
local G = require(script.Parent.Guard)
local Damage = require(script.Parent.Damage)
local Window = require(script.Parent.HitWindow)
local Strike = {}
function Strike.begin(actor, c, now)
	assert(G.number(now, 0) and G.number(c.windup, 0, 30) and G.number(c.active, 0, 30))
	assert(G.number(c.reach, 0.01, 500) and G.number(c.minDot, -1, 1) and G.number(c.power, 0.01, 1e6))
	local opens = now + c.windup
	local allowed = Window.new(opens, opens + c.active, c.limit)
	local cancelled = false
	local api = {}
	function api:cancel()
		cancelled = true
	end
	function api:hit(attacker, target, time, visible)
		if
			cancelled
			or attacker.id ~= actor
			or attacker.hp <= 0
			or actor == target.id
			or (attacker.team and attacker.team == target.team)
		then
			return nil, "actor"
		end
		local x, z = target.x - attacker.x, target.z - attacker.z
		local d = math.sqrt(x * x + z * z)
		local f = math.sqrt(attacker.fx ^ 2 + attacker.fz ^ 2)
		if not G.number(time, opens, opens + c.active) or not G.number(d, 0.001, c.reach) or not G.number(f, 0.001) then
			return nil, "distance"
		end
		local dot = (attacker.fx * x + attacker.fz * z) / (d * f)
		if not G.number(dot, c.minDot, 1.00001) or not visible(attacker, target) then
			return nil, "blocked"
		end
		local updated, report = Damage.resolve(target, c.power, time)
		if not updated or not allowed(target.id, time) then
			return nil, "contact"
		end
		return updated, report
	end
	return api
end
return Strike
