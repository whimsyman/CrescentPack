-- Combat | Manage a server-owned clip, spare rounds, shot sequence and interruptible reload.
-- Choose fire interval and capacity from a weapon definition. Give a fresh instance to each equipped weapon and accept the next shot ordinal only after validating the player.
local G = require(script.Parent.Guard)
local Magazine = {}
function Magazine.new(size, spare, interval, reload)
	assert(
		G.integer(size, 1, 1000)
			and G.integer(spare, 0, 100000)
			and G.number(interval, 0.001, 600)
			and G.number(reload, 0.001, 600)
	)
	local ammo, sequence, ready, loading, last = size, 0, 0, nil, 0
	local gun = {}
	local function advance(now)
		if not G.number(now, last) then
			return false
		end
		last = now
		if loading and now >= loading then
			local n = math.min(size - ammo, spare)
			ammo += n
			spare -= n
			loading = nil
		end
		return true
	end
	function gun:fire(ordinal, now)
		if not G.integer(ordinal, 1) or ordinal ~= sequence + 1 or not advance(now) then
			return false, "sequence"
		end
		if loading or now < ready or ammo == 0 then
			return false, "blocked"
		end
		ammo -= 1
		sequence = ordinal
		ready = now + interval
		return true, ammo
	end
	function gun:reload(now)
		if not advance(now) or loading or spare == 0 or ammo == size then
			return false
		end
		loading = now + reload
		return true, loading
	end
	function gun:cancel(now)
		if not advance(now) or not loading then
			return false
		end
		loading = nil
		return true
	end
	function gun:read(now)
		if not advance(now) then
			return nil
		end
		return { ammo = ammo, spare = spare, reloadingUntil = loading, sequence = sequence, nextShot = ready }
	end
	return gun
end
return Magazine
