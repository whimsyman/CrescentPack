-- Foundation | Assign stable rollout cohorts and preserve explicit include and exclude overrides.
-- Evaluate on the server using a stable integer user ID and a versioned experiment salt. Never rely on this for access control.
local Guard = require(script.Parent.Guard)
local Flags = {}
function Flags.bucket(id, key)
	if not Guard.integer(id, 1, 9e15) or not Guard.id(key) then
		return nil
	end
	local token = key .. "_" .. string.format("%.0f", id)
	local value = 239
	for i = 1, #token do
		value = (value * 131 + string.byte(token, i)) % 2147483647
	end
	-- Spread adjacent user IDs across the whole range, staying below 2^53.
	for _ = 1, 3 do
		value = (value * 48271 + 17) % 2147483647
	end
	return math.floor(value * 10000 / 2147483647)
end
function Flags.active(id, key, cfg)
	local bucket = Flags.bucket(id, key)
	if not bucket or not Guard.integer(cfg.basisPoints, 0, 10000) then
		return false
	end
	if cfg.off and cfg.off[id] then
		return false
	end
	if cfg.on and cfg.on[id] then
		return true
	end
	return bucket < cfg.basisPoints
end
return Flags
