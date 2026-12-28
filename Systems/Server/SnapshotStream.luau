-- Foundation | Send small ordered state patches and request a full snapshot after a missed revision.
-- Use only public scalar values. Track a separate stream per audience so private changes never leak into a broadcast.
local Guard = require(script.Parent.Guard)
local Stream = {}
function Stream.diff(before, after, revision)
	assert(Guard.integer(revision, 0, 1e12))
	local delta = { base = revision, next = revision + 1, values = {}, removed = {} }
	for key, v in after do
		assert(Guard.id(key) and (type(v) == "boolean" or (type(v) == "string" and #v < 1024) or Guard.number(v)))
		if before[key] ~= v then
			delta.values[key] = v
		end
	end
	for key in before do
		if after[key] == nil then
			table.insert(delta.removed, key)
		end
	end
	table.sort(delta.removed)
	return delta
end
function Stream.apply(current, revision, patch)
	if revision ~= patch.base or patch.next ~= revision + 1 then
		return nil, "resync"
	end
	local n = table.clone(current)
	for key, value in patch.values do
		n[key] = value
	end
	for _, key in patch.removed do
		n[key] = nil
	end
	return n, patch.next
end
return Stream
