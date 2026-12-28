---
tags: ["server", "cards", "module"]
summary: "Manage private hands with draw limits, card costs and single-use turn revisions."
---
# Hand

Manage private hands with draw limits, card costs and single-use turn revisions.

Keep the deck and discard pile on the server. Commit a returned hand before broadcasting a card animation.

**Dependencies**  [[Guard]]

## Interface

- `Hand.new(cap)`
- `Hand.draw(hand, deck, count)`
- `Hand.play(hand, revision, index, mana, catalog)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`cost` · `empty` · `full` · `stale`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Hand)
local deck = {
	draw = function(_, n)
		return table.create(n, "spark")
	end,
}
local h = assert(M.draw(M.new(3), deck, 2))
local cat = { spark = { cost = 2 } }
assert(not M.draw(h, deck, 2) and not M.play(h, 1, 1, 1, cat))
local n, mp, card = M.play(h, 1, 1, 3, cat)
assert(mp == 1 and card == "spark" and #n.cards == 1 and #h.cards == 2)
assert(not M.play(n, 1, 1, 3, cat))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Deck]] · [[DraftPacks]]
