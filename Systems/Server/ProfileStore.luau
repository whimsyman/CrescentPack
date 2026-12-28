-- Persistence | Acquire, refresh and release a leased player profile with conditional DataStore writes.
-- Inject a DataStore, a unique session token and server Unix time. Renew well before expiry. Stop gameplay on lost ownership and retry failed saves with backoff.
local Guard = require(script.Parent.Guard)
local Store = {}
function Store.new(data, lease)
	assert(Guard.integer(lease, 15, 3600))
	local api = {}
	local function commit(user, token, now, action, transform)
		assert(Guard.integer(user, 1) and Guard.number(now) and type(token) == "string" and token ~= "")
		local reason = "cancelled"
		local ok, value = pcall(function()
			return data:UpdateAsync("User_" .. user, function(old, info)
				if old ~= nil and (type(old) ~= "table" or old.version ~= 1 or type(old.data) ~= "table") then
					reason = "schema"
					return nil
				end
				old = old or { version = 1, data = {}, untilTime = 0, revision = 0 }
				local active = old.untilTime > now
				if active and old.owner ~= token then
					reason = "locked"
					return nil
				end
				if action ~= "open" and (not active or old.owner ~= token) then
					reason = "expired"
					return nil
				end
				local nextRecord = table.clone(old)
				if transform then
					local changed = transform(old.data, old.revision)
					if type(changed) ~= "table" then
						reason = "rejected"
						return nil
					end
					nextRecord.data = changed
					nextRecord.revision += 1
				end
				if action == "close" then
					nextRecord.owner = nil
					nextRecord.untilTime = 0
				else
					nextRecord.owner = token
					nextRecord.untilTime = now + lease
				end
				return nextRecord, { user }, if info then info:GetMetadata() else {}
			end)
		end)
		if not ok then
			return nil, "unavailable"
		end
		if not value then
			return nil, reason
		end
		return value, nil
	end
	function api:open(user, session, now)
		return commit(user, session, now, "open")
	end
	function api:update(user, session, now, change)
		return commit(user, session, now, "update", change)
	end
	function api:close(user, session, now, change)
		return commit(user, session, now, "close", change)
	end
	return api
end
return Store
