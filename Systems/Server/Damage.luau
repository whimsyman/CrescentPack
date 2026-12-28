-- Combat | Resolve armor, temporary shields, invulnerability and knockout transitions.
-- Take damage amounts from server-owned abilities. Validate line of sight, teams and hits before calling resolve.
local Guard = require(script.Parent.Guard)
local Damage = {}
function Damage.resolve(target, power, now)
	if
		not Guard.number(power, 0, 1e8)
		or not Guard.number(now)
		or target.hp <= 0
		or now < (target.immuneUntil or 0)
	then
		return nil
	end
	local n = table.clone(target)
	local adjusted = power * 100 / (100 + math.max(0, target.armor or 0))
	local absorbed = math.min(adjusted, target.shield or 0)
	n.shield = (target.shield or 0) - absorbed
	n.hp = math.max(0, target.hp - (adjusted - absorbed))
	return n, { blocked = absorbed, lost = target.hp - n.hp, knockout = n.hp == 0 }
end
return Damage
