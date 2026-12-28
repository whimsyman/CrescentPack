---
tags: ["server", "cards", "module"]
summary: "Shuffle a server-owned deck, draw without replacement and recycle discards."
---
# Deck

Shuffle a server-owned deck, draw without replacement and recycle discards.

Inject an integer random function. Keep the deck on the server and send each player only their own hand.

**Dependencies**  [[Guard]]

## Interface

- `Deck.new(cards, random)`
- `api:draw(n)`
- `api:discard(card)`
- `api:remaining()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Deck)
local d = M.new({ "A", "K", "J" }, function(a, b)
	return b
end)
assert(not d:draw(4) and d:remaining() == 3)
local cards = d:draw(2)
d:discard(cards[1])
local r = d:draw(2)
assert(r[1] == "A" and r[2] == "J" and not d:draw(1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DraftPacks]] · [[Hand]]
