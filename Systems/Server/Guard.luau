-- Foundation | Validate network numbers, identifiers and bounded strings before using them.
-- Call from your server handler before indexing tables. Reject unknown keys with a server-owned allowlist.
local G = {}
function G.number(x, lo, hi)
	return type(x) == "number"
		and x == x
		and x > -math.huge
		and x < math.huge
		and (lo == nil or x >= lo)
		and (hi == nil or x <= hi)
end
function G.integer(x, lo, hi)
	return G.number(x, lo, hi) and math.floor(x) == x
end
function G.id(s)
	return type(s) == "string" and #s > 0 and #s <= 64 and s:match("^[%w_%-]+$") ~= nil
end
function G.only(payload, allowed)
	if type(payload) ~= "table" then
		return false
	end
	for k in payload do
		if not allowed[k] then
			return false
		end
	end
	return true
end
return table.freeze(G)
