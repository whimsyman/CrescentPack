-- Roleplay | Manage revocable home keys with time limits and separate visit, decorate and storage privileges.
-- Use the property owner ID from the server. Check again when an edit commits so a key revoked during a long placement cannot be reused.
local G = require(script.Parent.Guard)
local Keys = {}
local roles = {
	visitor = { enter = true },
	builder = { enter = true, decorate = true },
	resident = {
		enter = true,
		decorate = true,
		store = true,
	},
}
function Keys.grant(deed, actor, member, role, expires, now)
	if
		actor ~= deed.owner
		or not G.integer(member, 1)
		or member == actor
		or not roles[role]
		or not G.integer(now, 0)
		or not G.integer(expires, now + 1, now + 2592000)
	then
		return nil
	end
	local keys = {}
	local count = 0
	for uid, k in deed.keys do
		if uid ~= member and k.expires > now then
			keys[uid] = k
			count += 1
		end
	end
	if count >= 64 then
		return nil, "full"
	end
	keys[member] = { role = role, expires = expires }
	return { owner = deed.owner, keys = keys }
end
function Keys.revoke(deed, actor, member)
	if actor ~= deed.owner or not deed.keys[member] then
		return nil
	end
	local keys = table.clone(deed.keys)
	keys[member] = nil
	return { owner = deed.owner, keys = keys }
end
function Keys.can(deed, member, action, now)
	if not G.integer(member, 1) or not G.integer(now, 0) or not roles.resident[action] then
		return false
	end
	if member == deed.owner then
		return true
	end
	local k = deed.keys[member]
	return k ~= nil and now < k.expires and roles[k.role] ~= nil and roles[k.role][action] == true
end
return Keys
