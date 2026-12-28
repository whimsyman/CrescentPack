-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local caster = { id = 1, hp = 8, team = "home", fx = 0, fz = -1, x = 0, z = 0 }
	local other = { id = 2, hp = 12, x = 1, z = -3, shield = 2 }
	local c = { windup = 0.2, active = 0.5, reach = 5, minDot = 0.5, power = 8, limit = 3 }
	local ok = function()
		return true
	end
	local s = M.begin(1, c, 0)
	assert(not s:hit(caster, other, 0, ok))
	assert(not s:hit(caster, other, 0.3, function()
		return false
	end))
	caster.fz = 1
	assert(not s:hit(caster, other, 0.3, ok))
	caster.fz = -1
	assert(s:hit(caster, other, 0.4, ok).hp == 6 and not s:hit(caster, other, 0.5, ok))
	s:cancel()
	other.id = 3
	assert(not s:hit(caster, other, 0.6, ok))
end
