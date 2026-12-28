---
tags: ["server", "rpg", "module"]
summary: "Resolve conversation branches with server-side requirements and validated transitions."
---
# Dialogue

Resolve conversation branches with server-side requirements and validated transitions.

Filter choices for display and revalidate when selected. Keep any player-written text out of this graph until filtered.

**Dependencies**  Standalone

## Interface

- `Dialogue.options(graph, id, flags)`
- `Dialogue.choose(graph, id, key, flags)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Dialogue)
local g = { hi = { choices = { enter = { requires = "key", to = "end", set = "seen" } } }, ["end"] = {} }
assert(not M.choose(g, "hi", "enter", {}))
local id, flags = M.choose(g, "hi", "enter", { key = true })
assert(id == "end" and flags.seen)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Durability]] · [[Equipment]] · [[SetBonuses]] · [[TalentTree]]
