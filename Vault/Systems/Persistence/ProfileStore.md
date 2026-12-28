---
tags: ["server", "persistence", "module"]
summary: "Acquire, refresh and release a leased player profile with conditional DataStore writes."
aliases: ["Profile Store"]
---
# ProfileStore

Acquire, refresh and release a leased player profile with conditional DataStore writes.

Inject a DataStore, a unique session token and server Unix time. Renew well before expiry. Stop gameplay on lost ownership and retry failed saves with backoff.

**Dependencies**  [[Guard]]

## Interface

- `Store.new(data, lease)`
- `api:open(user, session, now)`
- `api:update(user, session, now, change)`
- `api:close(user, session, now, change)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`unavailable`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ProfileStore)
local disk = {}
function disk:UpdateAsync(key, fn)
	local v, ids = fn(self[key])
	if v then
		assert(ids[1] == 17)
		self[key] = v
	end
	return v
end
local s = M.new(disk, 30)
assert(s:open(17, "a", 100))
assert(not s:open(17, "b", 110))
assert(s:update(17, "a", 111, function(data)
	local d = table.clone(data)
	d.coins = 4
	return d
end))
assert(not s:update(17, "a", 112, function()
	return nil
end))
assert(s:open(17, "b", 142).data.coins == 4)
assert(not s:close(17, "a", 144))
assert(s:close(17, "b", 144))
assert(s:open(17, "c", 145).revision == 1)
function disk:UpdateAsync()
	error("offline")
end
local v, err = s:open(17, "c", 146)
assert(not v and err == "unavailable")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Receipts]]
